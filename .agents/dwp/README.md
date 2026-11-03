# `.agents/dwp/` — DWP Agent Kit Placeholder

This directory is reserved for **Deep Work Plan** agent configuration once DWP is installed.

## Status

Placeholder only. Do not invent DWP skills, commands, or methodology here.

**Source of truth:** official DWP docs — [deepworkplan.com](https://deepworkplan.com/), [init](https://deepworkplan.com/init.md), [methodology](https://deepworkplan.com/methodology), [spec](https://deepworkplan.com/spec), [kit](https://deepworkplan.com/kit).

Agents must **follow** that documentation. Do **not** modify or rewrite official DWP methodology in this repository.

When DWP onboarding runs, it may populate `.agents/` with skills, agents, and commands. Future DWP content related to engineering execution belongs under this subtree or wherever official DWP places it—**merge carefully** with DBP content under [`.agents/dbp/`](../dbp/). Keep DBP rules in root [`AGENTS.md`](../../AGENTS.md).

## Non-negotiable rules for DWP agents

1. **DBP owns why / who / what.** DWP owns how / architecture / implementation / tests / deployment.
2. **Never invent business or product decisions.** If a task requires an unanswered business question, stop and follow [`.dbp/workflows/return-to-dbp.md`](../../.dbp/workflows/return-to-dbp.md).
3. **Trace engineering work to requirements.** Tasks should reference `REQ-*` IDs from [`requirements/`](../../requirements/).
4. **Respect the handoff contract.** Start from [`validation/readiness.md`](../../validation/readiness.md) and the approved DBP version recorded there.
5. **Do not silently invalidate DBP.** If implementation pressure suggests changing scope, open a DBP change (`CHG-*`), do not rewrite requirements in place without the change workflow.
6. **Do not invent or fork DWP.** Use official methodology/spec/kit as published.

## Related

- Root agent rules: [`AGENTS.md`](../../AGENTS.md)
- DBP specification: [`DEEP_BUSINESS_PLAN_SPEC.md`](../../DEEP_BUSINESS_PLAN_SPEC.md)
- DWP working state: [`.dwp/README.md`](../../.dwp/README.md)
- Official DWP: [deepworkplan.com](https://deepworkplan.com/)
