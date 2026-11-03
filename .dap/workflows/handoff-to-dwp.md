# Workflow: handoff-to-dwp (from DAP)

## Purpose

Hand approved DBP + DAP foundation to official Deep Work Plan.

## Preconditions

- DBP readiness approved
- DAP readiness `ready_for_dwp`

## Steps

1. Point agents to:
   - [`validation/readiness.md`](../../validation/readiness.md)
   - [`engineering/dap-readiness.md`](../../engineering/dap-readiness.md)
   - `engineering/*` foundation docs
   - `requirements/` (`REQ-*`)
2. Instruct: follow **official** DWP ([deepworkplan.com](https://deepworkplan.com/), [init.md](https://deepworkplan.com/init.md)). Do not invent DWP.
3. Recommend first DWP plan: **scaffold monorepo/apps** per stack, then feature plans.
4. Set DAP status `handed_off_to_dwp`.

## Must not

- Modify or fork official DWP docs inside this repo
