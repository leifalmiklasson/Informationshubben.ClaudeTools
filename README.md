# Informationshubben.ClaudeTools

Shared Claude Code skills (slash commands) for the Informationshubben platform.

## Skills

| Skill | Purpose |
|---|---|
| `/new-service-repo` | Scaffold a complete new service repository |
| `/new-spec` | Create an operation specification from template |
| `/implement-spec` | Implement a filled-in spec (code, tests, docs) |
| `/new-object` | Scaffold a domain object: JSON schema + description |
| `/new-mapping` | Scaffold a mapping document between two objects |

---

## Developer onboarding

### 1. Prerequisites

- [Claude Code](https://claude.ai/code) installed
- Windows with [Developer Mode enabled](https://learn.microsoft.com/en-us/windows/apps/get-started/enable-your-device-for-development)
  *(required for symlinks — skip if you use `-CopyMode`)*

### 2. Clone this repo

```powershell
git clone https://dev.azure.com/Informationshubben/Informationshubben.ClaudeTools/_git/Informationshubben.ClaudeTools
```

### 3. Install skills

```powershell
.\Informationshubben.ClaudeTools\scripts\Install-ClaudeSkills.ps1
```

This creates a symlink in `~/.claude/commands/` for each skill file.
Skills are immediately available in Claude Code across **all** repositories.

If Developer Mode is not enabled, add `-CopyMode`:

```powershell
.\scripts\Install-ClaudeSkills.ps1 -CopyMode
```

---

## Keeping skills up to date

```powershell
cd Informationshubben.ClaudeTools
git pull
```

**Symlink install** (default): `git pull` is all you need — symlinks point at the updated files automatically.

**Copy install** (`-CopyMode`): run the update script after pulling:

```powershell
.\scripts\Update-ClaudeSkills.ps1 -CopyMode
```

---

## Adding or updating a skill

1. Create or edit a `.md` file in `commands/`
2. Commit and push to `main`
3. Developers get the update on their next `git pull`

See `CLAUDE.md` for skill file conventions.

---

## Pipeline

`docs-to-wiki.yml` mirrors `docs/` to the platform wiki (`Informationshubben.Docs`) on every push to `main`.
