# skills

Skills for AI coding agents, by [tada.science](https://tada.science).
Each one is a folder of plain Markdown instructions that Claude Code,
Codex, and other agents that read skills can follow.

| Skill | What it does |
| --- | --- |
| [`github-profile`](skills/github-profile/SKILL.md) | Research, write and maintain a GitHub identity: profile README, biography, pinned repositories, and the repositories they lead to |

## Install

Clone the repository, and link the skills you want into your agent's
skill directory:

```sh
git clone https://github.com/tadascience/skills && cd skills
ln -s "$PWD/skills/github-profile" ~/.claude/skills/github-profile
ln -s "$PWD/skills/github-profile" ~/.codex/skills/github-profile
```

A skill that belongs to a tool lives with that tool, for example
[`ask-rene`](https://github.com/tadascience/rene/tree/main/skills/ask-rene).

## License

[MIT](LICENSE)
