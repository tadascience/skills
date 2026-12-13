#!/bin/sh
# Compare the expected members of a GitHub organisation with the actual ones.
# Read-only: every request is a GET. Needs `gh`, signed in as an owner of the
# organisation to see private memberships, invitations and repository access.
#
#   audit.sh ORG < members
#
# One expected member per line: LOGIN, or LOGIN and a name separated by a tab.
# Use "-" as the login of a member who has no account. "#" starts a comment.
# Exits 1 when there is a discrepancy, 2 when the audit could not be done.
set -u
[ $# -eq 1 ] || { echo "usage: audit.sh ORG < members" >&2; exit 2; }
org=$1
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT
tab=$(printf '\t')
bad=0
finding() { echo "- $*"; bad=1; }
has() { grep -qixF -- "$1" "$2"; }
# get FILE ENDPOINT JQ: stop rather than report an unreadable list as empty.
get() {
  gh api --paginate "$2" --jq "$3" > "$tmp/$1" 2> "$tmp/err" ||
    { echo "cannot read $2: $(tail -1 "$tmp/err")" >&2; exit 2; }
}

grep -v -e '^#' -e '^[[:space:]]*$' > "$tmp/expected"
[ -s "$tmp/expected" ] || { echo "no expected members on standard input" >&2; exit 2; }
cut -f1 "$tmp/expected" > "$tmp/logins"

role=$(gh api "user/memberships/orgs/$org" --jq .role 2>/dev/null)
[ "$role" = admin ] || { echo "not signed in as an owner of $org" >&2; exit 2; }

get members "orgs/$org/members?per_page=100" '.[].login'
get public "orgs/$org/public_members?per_page=100" '.[].login'
get owners "orgs/$org/members?role=admin&per_page=100" '.[].login'
get no2fa "orgs/$org/members?filter=2fa_disabled&per_page=100" '.[].login'
get invited "orgs/$org/invitations?per_page=100" '.[] | .login // .email'
get outside "orgs/$org/outside_collaborators?per_page=100" '.[].login'
get teams "orgs/$org/teams?per_page=100" '.[].slug'
get repos "orgs/$org/repos?per_page=100" '.[].name'

echo "## Membership"
while IFS="$tab" read -r login name; do
  if [ "$login" = - ]; then
    echo "- ${name:-unnamed}: no account (as the roster says)"
  elif ! has "$login" "$tmp/members"; then
    if has "$login" "$tmp/invited"; then finding "$login: invitation pending"
    else finding "$login: not a member"; fi
  else
    has "$login" "$tmp/public" || finding "$login: membership is private"
    for field in name bio blog; do
      value=$(gh api "users/$login" --jq ".$field // \"\"") || exit 2
      [ -n "$value" ] || finding "$login: profile has no $field"
    done
  fi
done < "$tmp/expected"
while read -r login; do
  has "$login" "$tmp/logins" || finding "$login: member, but not expected"
done < "$tmp/members"
while read -r login; do finding "$login: two-factor authentication is off"; done < "$tmp/no2fa"
[ $bad -eq 0 ] && echo "No discrepancy."

echo
echo "## Permissions (for review)"
echo "- owners: $(paste -sd' ' "$tmp/owners")"
echo "- outside collaborators: $(paste -sd' ' "$tmp/outside")"
echo "- teams: $(paste -sd' ' "$tmp/teams")"
gh api "orgs/$org" --jq '
  "- base permission: \(.default_repository_permission)",
  "- two-factor authentication required: \(.two_factor_requirement_enabled)",
  "- members can create repositories: \(.members_can_create_repositories)",
  "- members can create teams: \(.members_can_create_teams)",
  "- repository admins can delete or transfer: \(.members_can_delete_repositories)",
  "- repository admins can change visibility: \(.members_can_change_repo_visibility)",
  "- repository admins can invite outside collaborators: \(.members_can_invite_outside_collaborators)"' || exit 2

echo
echo "## Access beyond reading public repositories (owners left out)"
while read -r repo; do
  get access "repos/$org/$repo/collaborators?per_page=100" '.[] | "\(.login)\t\(.role_name)"'
  private=$(gh api "repos/$org/$repo" --jq .private) || exit 2
  while IFS="$tab" read -r login level; do
    has "$login" "$tmp/owners" && continue
    [ "$level" = read ] && [ "$private" = false ] && continue
    echo "- $repo: $login, $level"
  done < "$tmp/access"
done < "$tmp/repos" > "$tmp/report"
if [ -s "$tmp/report" ]; then cat "$tmp/report"; else echo "None."; fi
exit $bad
