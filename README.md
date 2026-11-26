# personal-skills

A private plugin marketplace that puts my local skills on my claude.ai account, so they work in Claude Desktop chat, claude.ai on the web and Cowork.

## How it works

- The local skill folders stay the source of truth. `scripts/sync.sh` lists them.
- `scripts/sync.sh` copies them into `plugins/personal-skills/skills/`, commits and pushes.
- A launchd job (`com.jimmysam.claude-skills-sync`) runs the script every hour and at login. Logs go to `~/Library/Logs/claude-skills-sync.log`.
- claude.ai pulls the repo through Customize > Plugins with Sync automatically on.

## Add or remove a skill

Edit the `SKILLS` list in `scripts/sync.sh`, then run it.

## Claude Code

Claude Code already loads these skills from `~/.claude/skills`, so the account copy (`personal-skills@synced`) is turned off there to avoid duplicates.
