# Workflow: handoff-to-dwp (from DBP)

## Purpose

Mark DBP as approved for the post-product engineering path.  
**Next stage is DAP (Deep Architecture Plan), not feature coding and not DWP execution yet.**

## Preconditions

- `validation/readiness.md` status is `ready_for_development`
- Human approval recorded

## Steps

1. Freeze the handoff package identity: `dbp_version` + listed IDs in [`validation/readiness.md`](../../validation/readiness.md).
2. Point the next stage to business/product/requirements paths listed there.
3. Require future engineering work to reference `REQ-*`.
4. Set DBP readiness toward `handed_off` when the team starts DAP (or keep `ready_for_development` until DAP starts — record explicitly).
5. Start DAP: [`.dap/workflows/start-dap.md`](../../.dap/workflows/start-dap.md).

## Human gates

- Confirmation that product definition is ready for technical foundation (DAP)

## Outputs

- DBP contract available to DAP
- DAP wizard may begin

## Next state

DBP: `HANDED_OFF` (or `READY_FOR_DEVELOPMENT` with DAP in progress)  
Then: **DAP** → later [`.dap/workflows/handoff-to-dwp.md`](../../.dap/workflows/handoff-to-dwp.md) for official DWP

## Must not

- Invent architecture or stack inside DBP docs (that is **DAP**)
- Skip DAP and hand feature work straight to coding agents
- Install DWP and implement features before `engineering/dap-readiness.md` is approved (unless human explicitly waives)
- Duplicate official DWP methodology in this repository
