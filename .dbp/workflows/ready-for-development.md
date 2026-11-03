# Workflow: ready-for-development

## Purpose

Pass the quality gate that allows DBP to declare readiness for engineering.

## Preconditions

- Lifecycle at `VALIDATING` (or equivalent completeness)
- [validate](validate.md) recently run

## Quality gates

1. No unresolved critical contradictions
2. No unanswered blocking decisions/questions
3. MVP and out-of-scope explicit
4. MVP requirements approved (or explicitly waived with rationale)
5. Handoff fields prepared in `validation/readiness.md`
6. Explicit human approval

## Steps

1. Confirm gates.
2. Populate readiness frontmatter (`dbp_version`, lists of DEC/REQ/ASM/RSK).
3. Obtain human approval.
4. Set readiness `status: ready_for_development`.
5. Update derived `dbp.yaml` readiness section.
6. Proceed to [handoff-to-dwp](handoff-to-dwp.md).

## Human gates

- Mandatory approval of readiness

## Outputs

- Approved [`validation/readiness.md`](../../validation/readiness.md)

## Next state

`READY_FOR_DEVELOPMENT`
