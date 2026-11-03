# Workflow: reject-change

## Purpose

Close a proposed change without altering approved reality.

## Preconditions

- `CHG-*` under human review

## Steps

1. Record rejection rationale and reviewers on `CHG-*`.
2. Set status to `rejected`.
3. Do not modify approved decisions or requirements for this change.
4. Optionally add follow-up open questions if rejection surfaces uncertainty.
5. Return to prior primary lifecycle state.

## Human gates

- Explicit rejection (or timeout policy defined by humans)

## Outputs

- Rejected `CHG-*` preserved in history

## Next state

Prior primary state (no silent edits to SoT)
