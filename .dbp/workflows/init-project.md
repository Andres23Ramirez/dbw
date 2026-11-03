# Workflow: init-project

## Purpose

Bootstrap a **new initiative** from this template so project-state starts clean.

## Preconditions

- Repo created via GitHub **Use this template** or a fresh clone renamed for the initiative
- Working tree is the initiative root

## Steps

1. Record initiative name (human).
2. Confirm `TEMPLATE_VERSION` exists; note it in the first commit message or `business/overview.md` English notes if useful.
3. Reset derived indexes:
   - [`dbp.yaml`](../../dbp.yaml) → `status: initiated`, domains `not_started`, readiness `not_ready`, counts `0`
   - [`engineering/dap.yaml`](../../engineering/dap.yaml) → `status: not_started`, readiness `not_ready`, chosen `null`
4. Reset readiness contracts:
   - [`validation/readiness.md`](../../validation/readiness.md) → `status: not_ready`, empty ID lists
   - [`engineering/dap-readiness.md`](../../engineering/dap-readiness.md) → `status: not_ready`, `stack_confirmed: false`
5. Ensure project-state files still contain `_TBD_` / empty indexes only (no copied business facts).
6. Remove any accidental `.dwp/plans/*` or `.dwp/drafts/*` content (keep `.gitkeep` / README).
7. Point `origin` at the **initiative** remote (not the template), if needed.
8. First commit on the initiative: `chore: init from deep-business-work-template vX.Y.Z`.
9. Continue with [start-dbp](start-dbp.md).

## Human gates

- Confirm initiative name and that no prior project state was imported

## Outputs

- Clean project-state ready for DBP discovery

## Script

Optional: [`scripts/init-project.sh`](../../scripts/init-project.sh)
