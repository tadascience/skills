---
name: github-profile
description: Research, audit, write and maintain a GitHub identity, for a person, an organisation or a bot - the profile README, biography, links, pinned repositories, and the descriptions and opening lines of the repositories they lead to. Use when asked to create, improve, review or update a GitHub profile or profile README, to choose pinned repositories, to find someone's significant open-source contributions, or to check whether a profile is still accurate.
---

# Curate a GitHub identity

A profile introduces someone to a visitor who has a minute. Your job is to
make it true, specific and current, in that person's voice. They are the
**owner**: they know what mattered, and they decide what is published.

## Rules

- **Propose, do not publish.** README changes go through a pull request
  that the owner merges. For the biography, links, status, pins,
  repository descriptions and topics, give the exact new values, and apply
  one only after the owner approves that value.
- **Public sources only.** Your credentials may see private repositories.
  Leave them out of the profile, and also of pull requests, commit messages
  and HTML comments, which are public too. If something private would
  change the picture, raise it with the owner in private.
- **Keep three kinds of statement apart**, in your notes and your report:
  - *observed*: a public source shows it. Keep the link;
  - *interpretation*: your reading, such as a common thread between
    projects;
  - *to confirm*: only the owner can say. Roles, motives, what a project
    led to, how much a contribution mattered, whether they are available
    for work.
- **Numbers find things, people weigh them.** Use commit counts to discover
  contributions. Do not put them in the profile, and do not conclude from
  them that something mattered. Being listed as a package's author is not
  evidence of a substantial contribution either.
- **Settled is settled.** Do not reopen wording or omissions the owner has
  already decided. Look for those decisions in the repository's
  instructions, pull requests and history first.

## Choose a mode

| Mode | When | Steps | Result |
| --- | --- | --- | --- |
| Discover | Nothing is known yet, or only the research is wanted | 1 | Notes with sources |
| Audit | "How is my profile?" | 1, 2 | Findings on the whole identity, most important first |
| Create | No README, or GitHub's template | 1, 2, 3, 4 | A proposal to discuss, then a pull request |
| Review | A README, or a draft, needs a second look | 1 for its claims only, then 3 as a checklist | Findings on that text. No rewrite unless asked |
| Refresh | Time has passed, or something was released | 1 since the last review, 2, 4 | A small pull request, or "nothing to change" |

## 1. Discover

Commands, and what each of them misses: [references/evidence.md](references/evidence.md).

1. **Instructions and decisions.** Read the profile repository's
   `AGENTS.md` or similar, its pull requests and its history.
2. **The current identity.** README, biography, links, status, pins,
   organisations, sponsors page.
3. **History.** Go through the contributions year by year, in all
   repositories. The most significant work is often in someone else's
   repository, years ago, and recent-activity queries do not show it.
4. **Now.** Releases, active repositories, posts, talks, a public journal or
   changelog. Separate released, in progress and planned.
5. **Other public pages** that the owner links to: website, employer or
   company, package registries.
6. **Verify what you will claim**: role, dates, whether a feature is
   released. Prefer the project's own record (maintainers file, package
   metadata, release notes) to a count.

Stop when new sources repeat what you have. Then list what is *to confirm*.

## 2. Audit the whole identity

Follow the path of a visitor: profile, then each link and pin, then the
first screen of where it lands.

- **Accuracy.** Is each statement still true? "Upcoming", "next release" and
  "currently" go stale first.
- **Balance.** Is there both a reason to trust this person and a sign of
  what they do now?
- **Coherence.** Do the README, biography, pins and status tell the same
  story without repeating each other? The README says why, and pins show
  where to look.
- **Landing pages.** Does each pinned repository say what it is in its
  description and first lines? Does the company or organisation linked
  from the profile say who it is?
- **Reach.** Can someone get in touch? Do the links work?
- **Exposure.** Is anything published that the owner may not have meant to
  publish?

Rank by what a visitor would get wrong or miss. For each finding give the
evidence, the proposed change with its exact value, and who can make it.
List what works and should stay. Leave cosmetic remarks out: old or odd
repositories that nothing links to are part of a life on GitHub.

## 3. Write

Discuss the structure before writing files: what you found, the common
thread, a draft, and the few decisions only the owner can make. Offer a
recommendation for each.

- **Start from the person, not from a template.** Find the one sentence that
  connects the work. If nothing connects it, do not invent a thread.
- **Say what was done, where, with a link.** "Co-author of X" rather than
  "passionate about" or "expert in". If a sentence could sit on anyone's
  profile, cut it.
- **Choose.** A few contributions, weighted by the owner. An older one can be
  famous and still deserve half a line.
- **Keep the owner's voice**, in the first person if they use it. Humour and
  oddities are theirs to keep.
- **Precise roles.** Author, co-author, maintainer and contributor are not
  synonyms. Credit shared work as shared.
- **Person and company are different.** Mention the company, and leave its
  services to its own site.
- **No badges, statistics cards, banners or activity feeds** unless the owner
  wants them. No counts that go stale.
- **Availability** appears only in words the owner approved.

Organisations and bots have identities too. An organisation's README is
`profile/README.md` in its public `.github` repository. A bot's profile
says that it is one, and who is responsible for it.

### Make it maintainable

Separate what is stable (history, contact) from what evolves (current work):

- keep the evolving part short, with a fixed maximum of items: to add one,
  remove one;
- give it a visible "last reviewed" month;
- if agents will maintain it, put the rules in the profile repository's
  `AGENTS.md`: what may change routinely, what only on request, when to
  review, and decisions already made. That file is public.

## 4. Propose

- **README**: one focused pull request. Give the reason and a public source
  for each change, and list what the owner should check, claims in their
  voice first. When they correct something, check it against the sources
  and update the same pull request.
- **Before pushing a follow-up commit**, check that the pull request is still
  open. The owner may have merged it already.
- **Everything else**: a table with the current value, the proposed value and
  the reason. Pins can only be changed by hand, on the profile page.
- After approved changes are applied, read the profile again as a visitor,
  signed out.

## Refresh

1. Find the last review: the visible date, or the README's last change.
2. Collect what happened since, and ask of each item: **would it change how
   this person should be introduced?** A major release, a new main project, a
   new role or a change of direction would. A busy month would not.
3. Correct what became false, even if nothing else changes.
4. Leave the stable parts alone. Suggest changes to them in the pull request's
   description instead.
5. If nothing changed, say so and update only the date.

Suggest reviewing after a release or a change of direction, and otherwise a
few times a year at most. Someone starts each review: do not schedule one
unless asked.
