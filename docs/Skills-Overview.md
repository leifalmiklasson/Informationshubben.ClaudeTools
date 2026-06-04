# Claude Skills — Overview

Shared Claude Code slash commands for the Informationshubben platform.
Maintained in `Informationshubben.ClaudeTools`. Install once, update with `git pull`.

## Available Skills

| Skill | Purpose |
|---|---|
| `/new-service-repo` | Scaffold a complete new service repository |
| `/new-spec` | Create an operation specification from template |
| `/implement-spec` | Implement a filled-in spec (code, tests, docs) |
| `/new-object` | Scaffold a domain object: JSON schema + description |
| `/new-mapping` | Scaffold a mapping document between two objects |

## Development workflow

```
/new-service-repo   →   repo is scaffolded
/new-spec           →   spec file created, user fills it in
/implement-spec     →   Claude implements, tests, and documents
/new-object         →   domain object schema and description added to docs/objects/
/new-mapping        →   mapping document added to docs/mappings/
```

## Installation

See [README](../README.md) for setup instructions.
