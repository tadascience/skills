# Agent instructions for skills

Public skills, usable by anyone with any agent that reads
`SKILL.md` files.

## Conventions

- One folder per skill under `skills/`, with a `SKILL.md` whose front
  matter has `name` (the folder's name) and `description` (what it does
  and when to use it). Longer material goes in `references/`, read only
  when needed.
- A skill is self-contained. It assumes no organisation, person or agent
  provider, and does not refer to the persona of whoever uses it.
- Write down what worked in real use. Do not add steps, modes or scripts
  for needs nobody has had yet.
- Commands in a skill have been run. Say what they miss.
- Everything here is public: no private names, paths or examples drawn
  from someone's private work.
- A skill that drives one tool lives in that tool's repository.

## Validation

Check the front matter, that relative links resolve, and run the commands
you changed.
