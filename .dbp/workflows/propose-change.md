# Workflow: propose-change

## Purpose

Propose a change to approved or in-progress DBP definition without silently rewriting reality.

## Preconditions

- Identified trigger (new evidence, stakeholder request, DWP feedback, etc.)

## Steps

1. Create `CHG-*` from [`.dbp/templates/change.md`](../templates/change.md).
2. Document trigger, current state, proposed state, reason, benefit, risks.
3. Enter conceptual overlay state `CHANGE_IN_PROGRESS`.
4. Perform impact analysis (business, product, requirements, DWP dependencies).
5. Set change status to `impact_analysis` then `human_review`.
6. Present recommendation to humans.

## Human gates

- Review of proposal (approval/rejection handled in sibling workflows)

## Outputs

- `changes/CHG-*.md` with impact analysis

## Next state

`HUMAN_REVIEW` → [approve-change](approve-change.md) or [reject-change](reject-change.md)
