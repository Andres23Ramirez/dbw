# Workflow: define-contracts

## Purpose

Define how **clients** (web / mobile / desktop) integrate with the **server/API** before feature coding.  
Not limited to “web frontend ↔ backend”.

## Preconditions

- Architecture draft exists
- `initiative_kind` recorded in `engineering/stack.md`

## Steps

1. From the DAP profile (`contracts` field in defaults):
   - `client_server` / `optional_client_server` → fill the contract
   - `na` / library public surface → mark N/A or document package API instead
2. Edit [`engineering/fe-be-contract.md`](../../engineering/fe-be-contract.md):
   - Which clients are in scope
   - API style, auth, errors, pagination, versioning
   - Shared types package path (monorepo)
3. Align with stack wizard API recommendation.
4. Human confirm.

## Next

[define-standards.md](define-standards.md)
