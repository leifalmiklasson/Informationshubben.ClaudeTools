# new-mapping

Scaffold a new mapping document between two objects or systems in the current service repository.

## Arguments

The user will provide arguments in this format (prompt for any that are missing):
`$ARGUMENTS`

Expected arguments:
- **sourceName** – Name of the source object or system, e.g. `LoanNotice`, `FortnoxInvoice`
- **targetName** – Name of the target object or system, e.g. `FormSubmission`, `InternalInvoice`
- **description** – One sentence describing the purpose or context of this mapping

If any argument is missing, ask for it before proceeding.

## What to do

1. Ensure `docs/mappings/` exists. Create it if not.

2. Create `docs/mappings/{sourceName}-to-{targetName}.md` using the template below, substituting:
   - `{sourceName}` → sourceName
   - `{targetName}` → targetName
   - `{description}` → description
   - Leave all other placeholders for the user to fill in.

3. Print the file path and:

```
Next steps:
1. Open docs/mappings/{sourceName}-to-{targetName}.md
   — fill in the field mapping table, transformation rules, unmapped fields, and example payloads
   (if schemas exist in docs/objects/, use them as the source of truth for field names)
```

---

## Mapping document template

```markdown
# {sourceName} → {targetName}

## Description
{description}

## Field Mapping

| Source Field | Target Field | Transformation | Notes |
|---|---|---|---|
| | | Direct | |

## Transformation Rules
<!-- Describe non-trivial transformations: enum conversions, format changes, computed fields, etc. -->

## Unmapped Fields

| Field | Source / Target | Reason |
|---|---|---|
| | | Intentionally ignored |

## Example

### Source ({sourceName})
```json
{
}
```

### Target ({targetName})
```json
{
}
```
```

---

## How to invoke

```
/new-mapping sourceName=LoanNotice targetName=FormSubmission description="Maps a loan notice document to the internal form submission model"
```
