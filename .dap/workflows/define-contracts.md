# Workflow: define-contracts

## Purpose

Define how frontend and backend integrate before feature coding.

## Preconditions

- Architecture draft exists
- FE and BE both in scope (if not, mark contract N/A with rationale)

## Steps

1. Fill [`engineering/fe-be-contract.md`](../../engineering/fe-be-contract.md):
   - API style (REST/OpenAPI, etc.)
   - Auth headers/cookies
   - Error shape
   - Pagination
   - Versioning
   - Shared types location in monorepo
2. Align with stack wizard API recommendation.
3. Human confirm.

## Next

[define-standards.md](define-standards.md)
