# jimmy-agent-skills

My personal agent skills in the open [Agent Skills](https://agentskills.io) format: one folder per skill with a `SKILL.md`. Any tool that reads that format can use them.

## Layout

- `skills/<name>/SKILL.md`: the skills.
- `.agents/skills`: a link to `skills/`, the path Devin, Codex and other agents scan in a repo.
- `.claude-plugin/`: manifests that let claude.ai, Claude Desktop and Cowork install the repo as a plugin marketplace.
- `scripts/sync.sh`: copies the skills listed in it from `~/.agents/skills`, commits and pushes.

## Source of truth

`~/.agents/skills` on my Mac is the source. Codex, the Devin CLI and other local agents read it directly, and `~/.claude/skills` links into it for Claude Code. This repo is a mirror for tools that can't see my disk.

A launchd job (`com.jimmysam.agent-skills-sync`) runs `scripts/sync.sh` every hour and at login. Logs go to `~/Library/Logs/agent-skills-sync.log`.

## Using it elsewhere

- **claude.ai, Claude Desktop, Cowork:** Customize > Plugins > Add marketplace > `jimmysamportfolio/jimmy-agent-skills`, install `jimmy-agent-skills`, turn on Sync automatically.
- **Another machine, any agent:** `npx skills add jimmysamportfolio/jimmy-agent-skills -g`, which installs into Claude Code, Codex, Cursor and other agents.
- **Devin and other cloud agents:** they pick up `.agents/skills` when they work in this repo.

## Add or remove a skill

Edit the `SKILLS` list in `scripts/sync.sh`, then run it.

## Claude Code

Claude Code already loads these skills from `~/.claude/skills`, so the account copy is turned off there to avoid duplicates.
