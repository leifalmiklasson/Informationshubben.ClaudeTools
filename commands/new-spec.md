# new-spec

Scaffold a new operation specification file in the current service repository.

## Arguments

The user will provide arguments in this format (prompt for any that are missing):
`$ARGUMENTS`

Expected arguments:
- **operationName** – PascalCase name of the operation, e.g. `LoanNoticeSupport`, `GetFormById`
- **description** – One sentence describing what this operation does
- **trigger** – How the operation is invoked, e.g. `HTTP`, `Queue: loan-notice-queue`, `Timer: daily at 02:00`

If any argument is missing, ask for it before proceeding.

## What to do

1. Ensure `specs/operations/` exists. Create it if not.

2. Resolve the spec template:
   - If `specs/_template.md` exists in the current repo, use it.
   - Otherwise fall back to the built-in template at the bottom of this file.

3. Create `specs/operations/{operationName}.md` by copying the template and substituting:
   - `{OperationName}` → operationName
   - `{date}` → today's date in `YYYY-MM-DD` format
   - `{trigger}` → trigger argument (populate the first Backend Endpoint row's Method column if trigger is HTTP, leave others blank)
   - `{description}` → description argument
   - Leave all other placeholders intact for the user to fill in.

4. Create `specs/operations/{operationName}.changelog.md`:

```markdown
# Changelog — {operationName}

## {date} — Initial draft

Specification created. Status: Draft.
Pending: fill in affected resources, operation tables, flows, and checklist.
```

5. Print the two file paths and:

```
Next steps:
1. Open specs/operations/{operationName}.md
   — fill in affected resources, operation tables, flow descriptions, and the "What to do" checklist
2. When ready, run: /implement-spec operationName={operationName}
```

---

## Built-in fallback template

Used when `specs/_template.md` does not exist in the repo.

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

---

## How to invoke

```
/new-spec operationName=LoanNoticeSupport description="Add upload, list, and download endpoints for Loan Notice documents" trigger=HTTP
```
