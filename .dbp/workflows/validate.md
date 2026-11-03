# Workflow: validate

## Purpose

Criticize the current DBP for contradictions, gaps, and readiness risks.

## Preconditions

- Sufficient artifacts exist to review (ideally through requirements)

## Steps

1. Scan for contradictions → `validation/contradictions.md`.
2. Scan risks and unsupported high-impact assumptions → `validation/risks.md`.
3. List unresolved / blocking questions → `validation/open-questions.md`.
4. Check traceability gaps (`REQ` without decision/product linkage).
5. Detect scope creep vs MVP / out-of-scope.
6. Optionally refresh derived files under `validation/generated/` (non-SoT).
7. Update readiness assessment in `validation/readiness.md` (do not set ready without gates + human approval).

## Human gates

- Acceptance of residual non-blocking risks/assumptions if proceeding

## Outputs

- Updated validation logs
- Blocker count for `dbp.yaml` / readiness

## Severity

`critical` | `warning` | `info` — critical may block readiness

## Next state

Remain in `VALIDATING`, return to earlier state to fix issues, or proceed to [ready-for-development](ready-for-development.md)
