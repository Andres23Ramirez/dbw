# Workflow: return-to-dbp

## Purpose

Route unanswered business/product questions from engineering back into DBP.

## Preconditions

- DWP (or human engineer) cannot proceed without a business/product decision
- Question cannot be answered purely technically

## Steps

1. Record the question in `validation/open-questions.md` (mark `Blocking?` as appropriate).
2. Link related `REQ-*` / DWP plan identifiers if known.
3. DBP agent (or human) analyzes: needs new evidence, assumption, decision, or change.
4. If definition must change, run [propose-change](propose-change.md).
5. Obtain human approval for material decisions.
6. Revalidate.
7. Update readiness / notify DWP to resume with the new `dbp_version` or change ID if needed.

## Human gates

- Any material decision or pivot

## Outputs

- Decision and/or `CHG-*`
- Updated requirements/product as needed
- Cleared or updated open question

## Flow

```text
DWP → Open Business Question → DBP → Decision/Change → Revalidation → DWP Resume
```

## Must not

- Invent the business answer inside DWP or engineering code comments as if approved
