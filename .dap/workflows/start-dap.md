# Workflow: start-dap

## Purpose

Start Deep Architecture Plan after DBP is ready for development.

## Preconditions

- [`validation/readiness.md`](../../validation/readiness.md) is `ready_for_development` or `handed_off` (DBP approved).
- Human agrees to run the stack/architecture wizard.

## Steps

1. Confirm DBP version from readiness frontmatter.
2. Set [`engineering/dap.yaml`](../../engineering/dap.yaml) to `status: dap_initiated`.
3. Seed placeholders under `engineering/` if empty.
4. Present wizard overview from [`.dap/defaults.yaml`](../defaults.yaml): this template is **delivery-agnostic** (API, web, mobile, multiplatform, …).
5. Enter [stack-wizard.md](stack-wizard.md) starting with **`initiative_kind`** (do not assume web).

## Human gates

- Confirmation to start DAP for this DBP version

## Outputs

- DAP initiated; wizard ready

## Next state

`STACK_WIZARD`
