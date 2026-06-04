# new-object

Scaffold a new domain object — JSON schema and description file — in the current service repository.

## Arguments

The user will provide arguments in this format (prompt for any that are missing):
`$ARGUMENTS`

Expected arguments:
- **objectName** – PascalCase name of the object, e.g. `LoanNotice`, `FormSubmission`
- **description** – One sentence describing what this object represents
- **sourceSystem** – Where this object originates, e.g. `PocLoanApi`, `External: Fortnox`, `Internal`

If any argument is missing, ask for it before proceeding.

## What to do

1. Ensure `docs/objects/` exists. Create it if not.

2. Create `docs/objects/{objectName}.schema.json`:

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "{objectName}",
  "title": "{objectName}",
  "description": "{description}",
  "type": "object",
  "properties": {
  },
  "required": []
}
```

3. Create `docs/objects/{objectName}.md` using the template below, substituting:
   - `{objectName}` → objectName
   - `{description}` → description
   - `{sourceSystem}` → sourceSystem
   - Leave all other placeholders for the user to fill in.

4. Print the two file paths and:

```
Next steps:
1. Open docs/objects/{objectName}.schema.json — define all properties, types, and required fields
2. Open docs/objects/{objectName}.md — fill in field descriptions, business rules, and usage examples
   (keep the Fields table in sync with the schema)
```

---

## Object description template

```markdown
# {objectName}

## Description
{description}

## Source System
{sourceSystem}

## Schema
See [{objectName}.schema.json](./{objectName}.schema.json)

## Fields

| Field | Type | Required | Description | Example |
|---|---|---|---|---|
| | | | | |

## Business Rules
<!-- Validation rules, allowed values, lifecycle states, constraints -->

## Usage Examples

### Example
```json
{
}
```
```

---

## How to invoke

```
/new-object objectName=LoanNotice description="Represents a loan payment notice document" sourceSystem=PocLoanApi
```
