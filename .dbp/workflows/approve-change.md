# Workflow: approve-change

## Purpose

Apply a human-approved change and revalidate.

## Preconditions

- `CHG-*` in `human_review` with complete impact analysis
- Explicit human approval recorded on the change

## Steps

1. Record approvers and approval date on `CHG-*`.
2. Set change status to `approved`.
3. Execute deterministic updates (Level 3):
   - Update affected business/product/requirements artifacts
   - Mark superseded decisions; create new `DEC-*` if needed
   - Update indexes and references
4. Note DWP dependencies that must be revisited.
5. Enter `REVALIDATING` and run [validate](validate.md).
6. Set change status to `implemented` when updates are complete.
7. Update derived `dbp.yaml` counts/status as appropriate.

## Human gates

- Approval itself (mandatory for material changes and pivots)

## Outputs

- Updated SoT artifacts
- Implemented change record
- Validation results

## Next state

Appropriate primary state after revalidation (may revoke readiness if needed)
