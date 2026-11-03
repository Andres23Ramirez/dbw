# Workflow: stack-wizard

## Purpose

Choose the technical stack **one step at a time**, like a CLI installer, using defaults from [`.dap/defaults.yaml`](../defaults.yaml).

## Interaction pattern

For each wizard step:

1. Announce step index and name.
2. Show **default** clearly.
3. Offer: **Accept** / **Alternatives** / **Recommend** (for recommend-only fields).
4. Wait for human choice. Do not assume silently.
5. Write the choice into [`engineering/stack.md`](../../engineering/stack.md).
6. Create an ADR under `engineering/adrs/` when the choice is material.

## Fixed-default steps (in order)

1. `repo_shape` → default **monorepo**
2. `backend` → default **nestjs**
3. `frontend` → default **nextjs**
4. `database` → default **postgresql** (alternative: **mongodb**)
5. `styling` → default **tailwindcss**
6. `backend_deploy` → default **fly.io**
7. `frontend_deploy` → default **vercel**

## Recommend-then-confirm steps

After fixed defaults, recommend and confirm:

- monorepo tool (if monorepo)
- language (default recommend TypeScript)
- API style (default recommend REST + OpenAPI)
- ORM/ODM (Prisma vs Mongoose by database)
- auth approach
- testing stack
- CI

Tie recommendations to DBP NFRs/constraints when possible.

## Example turn

```text
Agent: DAP wizard 2/7 — Backend
       Default: NestJS
       [A] Accept  [B] Show alternatives  [C] Explain fit to our requirements

Human: A

Agent: Saved backend=nestjs. Next 3/7 — Frontend (default Next.js)…
```

## Outputs

- Completed [`engineering/stack.md`](../../engineering/stack.md)
- ADRs as needed

## Next state

`STACK_DEFINED` → [define-architecture.md](define-architecture.md)
