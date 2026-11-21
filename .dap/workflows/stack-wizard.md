# Workflow: stack-wizard

## Purpose

Choose the technical stack **one step at a time**, like a CLI installer.  
Defaults come from [`.dap/defaults.yaml`](../defaults.yaml) and depend on the **initiative kind** chosen first.

## Critical rule

**Do not assume a web app.** Always run Step 1 (`initiative_kind`) before any Nest/Next/Expo/Fly defaults.

## Interaction pattern

For each step:

1. Announce step index and name.
2. Show **default** for the active profile (or “no default — choose”).
3. Offer: **Accept** / **Alternatives** / **Recommend**.
4. Wait for human choice. Do not assume silently.
5. Write into [`engineering/stack.md`](../../engineering/stack.md).
6. ADR under `engineering/adrs/` when material.

## Step 1 — Initiative kind (always)

Present options from `initiative_kinds` in defaults:

| Id | Meaning |
|----|---------|
| `web_app` | Browser UI (+ usually API) |
| `api_only` | Backend / API service only |
| `mobile_app` | iOS/Android |
| `multiplatform` | e.g. mobile + web + shared API |
| `desktop_app` | Desktop |
| `cli_tool` | CLI |
| `library_sdk` | Publishable library/SDK |
| `other` | Agent recommends a profile |

Default shown: `web_app` (convenient, **not mandatory**).

After choice, load `profiles.<kind>` and only ask steps listed there. Skip steps marked `skip`.

## Step 2 — Repo shape

Usually `monorepo` (default). May skip/suggest single package for `library_sdk`.

## Profile steps (examples)

### `web_app` (template’s classic path)

Backend NestJS → Frontend Next.js → PostgreSQL → Tailwind → Fly.io → Vercel  

### `api_only`

Backend NestJS → PostgreSQL → Fly.io  
(no frontend / styling / Vercel)

### `mobile_app`

Backend NestJS → Expo/React Native → PostgreSQL → Fly.io → EAS/stores  

### `multiplatform`

Shared NestJS API → Expo + Next.js → PostgreSQL → Tailwind (web) → Fly.io + Vercel + EAS  

## Recommend-then-confirm

After profile steps, recommend from the profile’s `recommend` block + `global_recommend` (CI, testing, language, ORM, auth, shared packages). Human confirms.

Mark N/A explicitly:

- `design_system` when profile says `na` (e.g. `api_only`, `cli_tool`)
- `fe-be-contract` / client–server contract when no remote API

## Example turn

```text
Agent: DAP wizard 1/N — Initiative kind
       What are we building?
       Default: web_app
       Alternatives: api_only | mobile_app | multiplatform | desktop_app | cli_tool | library_sdk | other
       [A] Accept web_app  [B] Pick another  [C] Recommend from DBP

Human: B → multiplatform

Agent: Profile=multiplatform. Next: repo shape (default monorepo)…
```

## Outputs

- [`engineering/stack.md`](../../engineering/stack.md) with `initiative_kind` + profile choices
- ADRs as needed
- Update [`engineering/dap.yaml`](../../engineering/dap.yaml) `chosen.initiative_kind`

## Next state

`STACK_DEFINED` → [define-architecture.md](define-architecture.md)
