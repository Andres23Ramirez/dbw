# `.agents/dap/` — DAP Agent Kit Placeholder

Placeholder for future Deep Architecture Plan agent behavior.

## Normative

- [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](../../DEEP_ARCHITECTURE_PLAN_SPEC.md)
- Wizard: [`.dap/workflows/stack-wizard.md`](../../.dap/workflows/stack-wizard.md)
- Defaults: [`.dap/defaults.yaml`](../../.dap/defaults.yaml)

## Rules

1. Run the stack wizard step-by-step; **start with `initiative_kind`** (never assume web); present profile defaults; wait for human accept/override. In **brownfield** repos, run [`audit-existing-codebase.md`](../../.dap/workflows/audit-existing-codebase.md) to detect *as-is* stack/architecture first and confirm gaps with the human.
2. Do not invent business decisions — return to DBP.
3. Do not start feature coding; DAP produces foundation docs (+ optional scaffold only if asked).
4. Do not rewrite official DWP.
5. Human-iteration docs: ES+EN; agents use English only.
