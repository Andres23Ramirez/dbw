# Workflow: validate-dap

## Purpose

Criticize DAP completeness before READY_FOR_DWP.

## Checks

- `initiative_kind` chosen and human-confirmed
- Stack fully recorded and confirmed for the active profile
- Architecture boundaries clear
- Client↔server contract (`fe-be-contract.md`) present or explicitly N/A
- Coding standards present for chosen surfaces
- Design system present or explicitly N/A
- Deployment / distribution baseline present
- Critical open questions resolved or accepted
- Traceability to DBP constraints/NFRs noted where relevant
- (Brownfield only) `validation/adoption-audit.md` technical gaps classified into immediate hygiene vs DWP leveling backlog

## Next

[ready-for-dwp.md](ready-for-dwp.md) or fix gaps
