---
name: github-membership
description: Audit who belongs to a GitHub organisation and what they can do there - missing, unexpected or private memberships, incomplete profiles, and permissions that go beyond documented responsibilities - and prepare onboarding checklists for people and machine accounts. Use when asked to check an organisation's members or permissions, to onboard a member or a bot, or to compare a team page with the People directory. Read-only, it proposes changes and applies none.
---

# Audit an organisation's membership

Compare who should be in the organisation with who is, and what they may do
with what they need. For the content of a profile, use a profile skill such
as `github-profile`.

## Rules

- **Report, do not change.** Creating accounts, sending invitations,
  changing roles, settings or repository access: give the owner the exact
  change and let them make it.
- **Membership is not permission.** Belonging to the organisation justifies
  no repository access. Ask which task needs it.
- **Use the list that exists.** The expected members come from the
  organisation's own team page or roster. Do not start a second one.
- **The report is private.** It names private memberships and access. Do not
  put it in a public issue or pull request.

## Audit

1. Find the roster, and where each member's responsibilities are written.
2. Run [scripts/audit.sh](scripts/audit.sh), signed in to `gh` as an owner.
   It only reads:

   ```sh
   printf 'octocat\tMona\n-\tSomeone without an account\n' |
     scripts/audit.sh ORG
   ```

3. Compare each access it lists with the documented responsibilities.
   Report access nobody can explain, and duties that lack the access they
   need.
4. Look at each profile and avatar against the roster. A machine account
   says that it is one, and who is responsible for it.
5. Report the discrepancies, most important first: evidence, exact proposed
   change, who can make it.

The script does not see tokens and their scopes, deploy keys, installed
GitHub Apps, pronouns, or whether an avatar is the right one. Check these
by hand.

## Before proposing a new account

Ask what the member will do on GitHub. If nothing, a page or a line in the
roster is enough, and having no account is not a discrepancy.

Read GitHub's current
[terms](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service)
(Account Requirements). When last read, on 2026-12-13, they asked that a human
create each account, and allowed one person or legal entity one free account
plus one free machine account, used only for automated tasks. Count the
accounts the owner already has. If one more does not fit, say so, and do not
look for a way around it.

A GitHub App acts under its own name without a user account or a seat. It is
installed on an organisation rather than invited to it.

## Onboarding checklist

Give the owner the steps that apply, with exact values:

1. Account, created by a human, with two-factor authentication.
2. Profile: name, biography, link, avatar.
3. Invitation, as a member. Sent by an owner.
4. Acceptance, signed in as the new member.
5. Public membership: the member sets it on the People page. An owner
   cannot do it for them.
6. Repository access, only for a named task, at the lowest level.
7. A token, only if something will use it, with the narrowest scope.
8. Run the audit again, and check the People page signed out.
