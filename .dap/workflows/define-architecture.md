# Workflow: define-architecture

## Purpose

Document system architecture and boundaries for the chosen stack.

## Preconditions

- Stack defined in `engineering/stack.md`

## Steps

1. Draft [`engineering/architecture.md`](../../engineering/architecture.md): contexts, apps/packages in monorepo, data flow, auth boundaries.
2. Keep aligned with DBP capabilities/MVP — do not invent product scope.
3. Record ADRs for contested structure choices.
4. List open tech questions in `engineering/open-questions.md`.

## Human gates

- Review/approve architecture overview (or iterate)

## Next

[define-contracts.md](define-contracts.md)
