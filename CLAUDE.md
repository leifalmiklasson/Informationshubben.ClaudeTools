# Informationshubben.ClaudeTools

This is the shared Claude Code skills repository for the Informationshubben platform.

## What this repo contains

- `commands/` — Skill files (`.md`) that define Claude slash commands
- `scripts/` — PowerShell scripts for developer onboarding and updates
- `docs/` — Documentation mirrored to the platform wiki via the pipeline
- `.azure-pipelines/docs-to-wiki.yml` — Mirrors `docs/` to `Informationshubben.Docs` on push to `main`

## How skills work

Each `.md` file in `commands/` becomes a slash command in Claude Code.
Developers install them via symlinks so that a `git pull` here instantly
updates all skills on their machine — no reinstall needed.

## When working in this repo

- To **add a skill**: create a new `.md` file in `commands/` following the existing pattern
- To **update a skill**: edit the `.md` file — symlinked developers get the change on their next `git pull`
- To **document a skill**: add or update a page in `docs/` — it will appear in the wiki after merge to `main`
- Do **not** add service-specific files here; those belong in the service repo

## Skill file conventions

- File name = slash command name (e.g. `new-spec.md` → `/new-spec`)
- First line: `# {skill-name}` heading
- Include: Arguments section, What to do steps, How to invoke example
- Use `$ARGUMENTS` as the placeholder for runtime arguments
