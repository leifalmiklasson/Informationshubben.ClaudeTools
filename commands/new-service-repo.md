# new-service-repo

Set up the complete scaffold for a new service repository in the Informationshubben platform.

## Arguments

The user will provide arguments in this format (prompt for any that are missing):
`$ARGUMENTS`

Expected arguments (space- or newline-separated, or ask interactively):
- **repoName** – Full repo name, e.g. `Informationshubben.LoanManager`
- **serviceName** – Short PascalCase domain name used in namespaces and folders, e.g. `LoanManager`. If the user types it in lowercase, convert to PascalCase before using it.
- **azureFunctionName** – Name of the Azure Function trigger class, e.g. `LoanManagerHttpTrigger`
- **description** – One sentence describing what the service does
- **apimExposed** – `yes` or `no` — will this service be exposed through APIM?

If any argument is missing, ask for it before proceeding.

## What to create

Work in the current directory. Create all files and folders listed below.

### Folder structure

```
{repoName}/
├── .azure-pipelines/
│   ├── deploy-code.yml
│   └── docs-to-wiki.yml
├── architecture/
│   ├── Overview.md
│   └── decisions/
│       └── .gitkeep
├── docs/
│   ├── Specification.md
│   ├── Development-Process.md
│   ├── objects/
│   │   └── .gitkeep
│   ├── mappings/
│   │   └── .gitkeep
│   └── Postman/
│       └── .gitkeep
├── specs/
│   ├── _template.md
│   └── operations/
│       └── .gitkeep
├── iac/
│   ├── main.bicep
│   ├── main.bicepparam
│   └── environments/
│       ├── dev.bicepparam
│       ├── test.bicepparam
│       └── prod.bicepparam
├── src/
│   └── {serviceName}/
│       ├── {serviceName}.csproj
│       └── Functions/
│           └── {azureFunctionName}.cs
├── tests/
│   ├── {serviceName}.Unit.Tests/
│   │   ├── {serviceName}.Unit.Tests.csproj
│   │   └── {serviceName}FunctionTests.cs
│   └── {serviceName}.Integration.Tests/
│       ├── {serviceName}.Integration.Tests.csproj
│       └── {serviceName}IntegrationTests.cs
├── {repoName}.sln
└── README.md
```

---

### `.azure-pipelines/deploy-code.yml`

Azure DevOps pipeline that builds, tests, and deploys the Azure Function.
Trigger on `develop` branch, paths `src/**` and `iac/**`.
Include stages: Build → Test (unit) → Deploy Dev → Integration Test → Deploy Test → Deploy Prod (manual approval).
Use a `dotnet build`, `dotnet test`, and `AzureFunctionApp@2` task pattern.
Add placeholders for variable group names: `vg-{serviceName}-dev`, `vg-{serviceName}-test`, `vg-{serviceName}-prod`.

### `.azure-pipelines/docs-to-wiki.yml`

Mirror this template exactly:

```yaml
name: docs-publish-{serviceName}

trigger:
  branches:
    include:
      - develop
  paths:
    include:
      - docs/**

pr: none

pool:
  vmImage: 'ubuntu-latest'

resources:
  repositories:
    - repository: templateRepo
      type: git
      name: Informationshubben/Informationshubben.Docs
      ref: refs/heads/main
    - repository: targetRepo
      type: git
      name: Informationshubben/Informationshubben.Docs
      ref: refs/heads/main

steps:
- template: templates/publish-docs-generic.yml@templateRepo
  parameters:
    sourceDocs: 'docs'
    targetFolder: '{serviceName}'
    targetBranch: 'main'
    commitMessage: 'Update {serviceName} docs from {repoName}'
```

### `docs/Specification.md`

Service-level overview spec. This is a living index — individual operation details live in `specs/operations/`.

```markdown
# {serviceName} — Specification

## Purpose
{description}

## Status
Draft

## Operations
<!-- Each implemented operation links to its spec in specs/operations/ -->

| Operation | Spec | Status |
|---|---|---|
| | | Draft |

## Non-Functional Requirements
| ID | Requirement |
|---|---|
| NFR-001 | |

## Data Model
<!-- Key entities and their fields. Details per operation live in each spec file. -->

## Dependencies
<!-- External systems, backends, named values needed in APIM/KeyVault -->

## Out of Scope
<!-- Explicit exclusions to prevent scope creep -->
```

### `docs/Development-Process.md`

Documents the spec-first development workflow:

```markdown
# Development Process — {serviceName}

This service follows a specification-first, operation-by-operation development flow.

## Flow — per operation

1. **New spec** — Run `/new-spec` to scaffold `specs/operations/{OperationName}.md`.
   Fill in the description, affected resources, APIM/backend operation tables,
   flow descriptions, and the "What to do" checklist.

2. **Claude implements** — Run `/implement-spec` pointing at the filled-in spec.
   Claude reads the spec, works through the checklist, writes code and tests,
   and updates documentation.

3. **Documentation updated** — `docs/{OperationName}.md` is created or updated
   with the operation tables, flow, and error codes.
   The Postman collection in `docs/Postman/` is updated if APIM-exposed.

4. **Changelog appended** — `specs/operations/{OperationName}.changelog.md`
   records what was done, which checklist items were completed, and the date.

## Spec lifecycle

Completed checklist items are never removed — they become a record of what was built.
Re-running `/implement-spec` on an updated spec appends a new changelog entry
and implements only the new or changed items.

## Branching

- `develop` — active development, triggers docs pipeline and code pipeline to Dev
- `main` — production-ready, triggers deploy to Prod after manual approval

## Skills reference

| Task | Skill |
|---|---|
| Create a new operation spec | `/new-spec` |
| Implement a filled-in spec | `/implement-spec` |
| Add a domain object (schema + description) | `/new-object` |
| Add a mapping document | `/new-mapping` |
| Scaffold a new service repo | `/new-service-repo` |
```

### `specs/_template.md`

This is the template `/new-spec` copies when creating a new operation spec.

```markdown
# {OperationName}

## Description
{description}

## Status
Draft

## Affected Resources

| Resource | Change |
|---|---|
| | |

## Operations

### APIM Operations
<!-- Remove this section if not APIM-exposed -->

| Method | APIM Path | Backend Path | Description |
|--------|-----------|--------------|-------------|
| | | | |

### Backend Endpoints

| Method | Route | Description |
|--------|-------|-------------|
| | | |

### Database
<!-- List tables/views used. Note if no DB changes are needed. -->

- Table: `` — 
- View: `` — 

## Flow Description

### {Flow name, e.g. "Create", "Get", "Download"}
1. Client sends `{METHOD} {path}` with ...
2. APIM rewrites to `{backend path}` on {backend}
3. Controller ...
4. Repository ...
5. Returns `{status}` with ...

## What to do
- [ ] 
- [ ] Update this specification file
```

### `architecture/Overview.md`

High-level architecture document with placeholders:

```markdown
# Architecture — {serviceName}

## Overview
{description}

## Component Diagram
<!-- Add diagram here (Mermaid or image) -->

## Infrastructure
- Azure Function App (Consumption plan)
- Exposed via APIM: {apimExposed}
- Environments: Dev / Test / Prod

## Key Design Decisions
See `decisions/` folder.

## Dependencies
| System | Purpose |
|---|---|
| | |
```

### `README.md`

Standard README with sections: Overview, Getting Started (local dev prerequisites, `func start`), Pipeline overview table, links to Specification and Architecture.

### IaC files

`iac/main.bicep` — Azure Function App bicep with parameters for `environmentName`, `functionAppName`, `storageAccountName`. Include Storage Account, App Service Plan (Consumption Y1), Application Insights, and Function App resources.

`iac/main.bicepparam` — Root param file with empty placeholders.

`iac/environments/*.bicepparam` — Param files setting `environmentName` to `dev`/`test`/`prod` and providing placeholder values for `functionAppName` and `storageAccountName`.

### Source files

`src/{serviceName}/{serviceName}.csproj` — .NET 10 isolated Azure Functions project (target framework `net10.0`). Include packages: `Microsoft.Azure.Functions.Worker`, `Microsoft.Azure.Functions.Worker.Extensions.Http`, `Microsoft.Azure.Functions.Worker.Extensions.Http.AspNetCore`, `Microsoft.Azure.Functions.Worker.Sdk`, `Microsoft.ApplicationInsights.WorkerService`, `Microsoft.Azure.Functions.Worker.ApplicationInsights`.

`src/{serviceName}/Functions/{azureFunctionName}.cs` — HTTP trigger stub. Use `[HttpTrigger(AuthorizationLevel.Function, "get", "post", Route = "...")]`. Include a `// TODO: implement — see specs/operations/ for operation specifications` comment.

### Test projects

Both `.csproj` files target `net10.0`, reference the main project, and include `xunit`, `xunit.runner.visualstudio`, `Microsoft.NET.Test.Sdk`, and `coverlet.collector`.

Each test project gets one placeholder test class with a `// TODO: add tests — see specs/operations/ for operation specifications` comment:
- `{serviceName}FunctionTests.cs` in the unit test project
- `{serviceName}IntegrationTests.cs` in the integration test project

### Solution file

`{repoName}.sln` — Generate a valid `.sln` file with fresh GUIDs. Include all three projects. Use PowerShell `[System.Guid]::NewGuid()` to generate the GUIDs rather than hardcoding them.

---

## After creating all files

Print a summary table of all files created.

Print the next steps:
- Run `/new-spec` to create your first operation spec in `specs/operations/`
- Fill in `docs/Specification.md` with service-level NFRs, data model, and dependencies
- Create variable groups `vg-{serviceName}-dev/test/prod` in Azure DevOps
- Register the pipelines in Azure DevOps pointing to `.azure-pipelines/`
- If `apimExposed=yes`: add the API definition to `Informationshubben.Infrastructure`

---

## Suggested additional inputs to consider

| Input | Why |
|---|---|
| `triggerType` | `http` / `queue` / `timer` / `blob` — shapes the stub and IaC |
| `apimApiPath` | If APIM-exposed, the base path (e.g. `loan/api`) — pre-fills the APIM work |
| `organization` | Azure DevOps org name, for pipeline resource references |

## How to invoke

```
/new-service-repo repoName=Informationshubben.LoanManager serviceName=LoanManager azureFunctionName=LoanManagerHttpTrigger description="Handles loan applications and status updates" apimExposed=yes
```

---

The key design decisions baked into this skill:
- **Per-operation specs** in `specs/operations/` — each operation has its own spec and changelog
- **`docs/Specification.md` is a service-level index** — it links to operation specs, not duplicates them
- **`docs-to-wiki.yml` mirrors `docs/`** — operation docs land in the wiki automatically on push
- **Architecture decisions folder** gives you a place to record ADRs without cluttering the main doc
