# Collecting evidence

Read-only commands for the [GitHub CLI](https://cli.github.com), and what
each of them misses. Set `LOGIN` first:

```sh
LOGIN=octocat
```

## The identity as it is

```sh
gh api users/$LOGIN
gh api graphql -f login=$LOGIN -f query='query($login:String!){user(login:$login){
  pronouns status{emoji message} hasSponsorsListing
  socialAccounts(first:10){nodes{provider url}}
  organizations(first:30){nodes{login name description websiteUrl}}
  pinnedItems(first:6){nodes{... on Repository{
    nameWithOwner description homepageUrl isArchived
    repositoryTopics(first:20){nodes{topic{name}}}
    latestRelease{tagName publishedAt}}}}}}'
gh api repos/$LOGIN/$LOGIN/readme -H "Accept: application/vnd.github.raw"
gh pr list -R $LOGIN/$LOGIN --state all
```

- A 404 on the README means that there is none.
- With the owner's own credentials, organisations whose membership is not
  public, and other private information, can appear. Check signed out before
  treating something as public.
- For an organisation: `gh api orgs/$LOGIN`, and `profile/README.md` in its
  `.github` repository.

## History, year by year

`repositoriesContributedTo` returns only recent contributions. This covers
a career:

```sh
for y in $(seq 2012 $(date +%Y)); do
  echo "== $y"
  gh api graphql -f login=$LOGIN -f from=$y-01-01T00:00:00Z -f to=$y-12-31T23:59:59Z -f query='
    query($login:String!,$from:DateTime!,$to:DateTime!){user(login:$login){
      contributionsCollection(from:$from,to:$to){
        commitContributionsByRepository(maxRepositories:100){
          repository{nameWithOwner isPrivate} contributions{totalCount}}}}}' \
    --jq '.data.user.contributionsCollection.commitContributionsByRepository[]
      | select(.repository.isPrivate | not)
      | [.contributions.totalCount, .repository.nameWithOwner] | @tsv' |
    sort -rn | head -8
done
```

Keep the filter on private repositories: the owner's credentials see them.

It misses commits made with an email not linked to the account, work outside
the default branch, most squashed work by co-authors, and anything before the
project or the person came to GitHub. Repositories keep their current name:
work done under another owner appears under the new one.

For one project, first and last commits:

```sh
for order in asc desc; do
  gh api "search/commits?q=author:$LOGIN+repo:OWNER/REPO&sort=author-date&order=$order&per_page=1" \
    --jq '"\(.total_count) \(.items[0].commit.author.date) \(.items[0].html_url)"'
done
```

What someone worked on, from the titles of their merged pull requests:

```sh
gh api -X GET search/issues -f per_page=50 \
  -f q="author:$LOGIN repo:OWNER/REPO is:pr is:merged" \
  --jq '.items[] | "\(.created_at[:10]) #\(.number) \(.title)"'
```

Search is rate-limited: pause between requests.

## Beyond GitHub

- Package registries (CRAN, PyPI, npm, crates.io) list authors and
  maintainers. Being listed can mean one patch: confirm with the owner.
- Foundations publish who their committers are.
- Mailing list archives and conference programmes go back further than GitHub.
- A project's release notes say what is released. A merged pull request does
  not.

## Links

```sh
gh api repos/$LOGIN/$LOGIN/readme -H "Accept: application/vnd.github.raw" |
  grep -oE 'https?://[^)> "]+' | sort -u |
  while read -r u; do
    echo "$(curl -sL -o /dev/null -m 20 -w '%{http_code}' "$u") $u"
  done
```

LinkedIn answers 999 to scripts whether or not the page exists. Ask the owner
to check that one.

## What can be changed, and how

| Element | How |
| --- | --- |
| Profile README | Pull request on `LOGIN/LOGIN`, a public repository |
| Biography, website, company, location | Settings, or `gh api -X PATCH user` with the `user` scope |
| Status | Profile page, or the GraphQL mutation `changeUserStatus` |
| Pinned repositories | By hand on the profile page. There is no API |
| Repository description, website, topics | `gh repo edit`, with admin rights on the repository |
| Organisation description and website | An owner of the organisation, in its settings |

All of these need the owner's approval of the exact value.
