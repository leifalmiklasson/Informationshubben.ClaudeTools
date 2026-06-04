# implement-spec

Read a completed operation specification and implement the code, tests, and documentation.

## Arguments

The user will provide arguments in this format (prompt for any that are missing):
`$ARGUMENTS`

Expected arguments:
- **operationName** – The operation to implement, e.g. `LoanNoticeSupport`. Resolves to `specs/operations/{operationName}.md`. The user may also pass a full file path.

If the argument is missing, list the `.md` files in `specs/operations/` (excluding `_template.md` and `*.changelog.md`) and ask which one to implement.

## What to do

### 1. Read the spec

Read `specs/operations/{operationName}.md`. Stop with an error if it does not exist.

Check that the spec has at least one unchecked item in the **"What to do"** checklist. If all items are already checked, report that the spec is fully implemented and stop.

Read the following sections to guide implementation:
- **Affected Resources** — which projects and components are involved
- **APIM Operations** — public/internal APIM paths and their backend mappings
- **Backend Endpoints** — routes and HTTP methods to implement
- **Database** — tables and views to query; note whether schema changes are needed
- **Flow Description** — the full request path for each operation (Client → APIM → Controller → Repository → DB → Response)

### 2. Implement each checklist item

Work through the unchecked items in **"What to do"** one at a time.

For each item:
- Identify which layer it belongs to (Controller, Repository, Interface, IaC, APIM bicep, etc.)
- Create or update the relevant file in `src/`
- Follow the flow descriptions exactly — method names, route parameters, and return shapes should match the spec tables
- For APIM operations: add or update the bicep operation definitions as described
- For repository methods: query the table/view named in the Database section

After completing each checklist item, mentally check it off. At the end, mark all completed items in the spec file by replacing `- [ ]` with `- [x]`.

### 3. Write tests

Unit tests (`tests/{serviceName}.Unit.Tests/`):
- One test class per new controller or repository class.
- Name test methods after the operation and the scenario, e.g. `UploadLoanNotice_Returns201_WhenValid`, `GetLoanNoticeList_Returns404_WhenSsnNotFound`.
- Mock external dependencies (repositories, HTTP clients).

Integration tests (`tests/{serviceName}.Integration.Tests/`):
- One test class per spec file.
- Cover: happy path for each endpoint, 404 when resource not found, 400 for invalid input.

### 4. Update operation documentation

Create or overwrite `docs/{operationName}.md`:

```markdown
# {OperationName}

## Description
{from spec}

## APIM Operations
{APIM Operations table from spec}

## Backend Endpoints
{Backend Endpoints table from spec}

## Database
{Database section from spec}

## Flows
{Flow Description section from spec}
```

If the service is APIM-exposed, also update `docs/Postman/` with a request example for each new endpoint.

### 5. Update the service-level spec index

In `docs/Specification.md`, add or update the row for this operation in the **Operations** table:

```
| {operationName} | [spec](../specs/operations/{operationName}.md) | Implemented |
```

### 6. Append to the changelog

Append a new entry at the top of `specs/operations/{operationName}.changelog.md`:

```markdown
## {today's date} — Implemented

**Checklist items completed:**
- (list each item that was checked off)

**Files created/changed:**
- src/... 
- tests/...
- docs/{operationName}.md

**Notes:** {any decisions made that deviated from or were not specified in the spec}
```

Also update the **Status** field in the spec from `Draft` to `Implemented`.

### 7. Print a summary

Print a table of all files created or changed, grouped by: Source / Tests / Documentation / Spec.

---

## How to invoke

```
/implement-spec operationName=LoanNoticeSupport
```
