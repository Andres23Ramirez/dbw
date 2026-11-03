# Workflow: discovery

## Purpose

Gather evidence and reduce highest-value uncertainty conversationally.

## Preconditions

- DBP started (`INITIATED` or later)
- Agent autonomy at least Level 0–2 for questions and proposals

## Steps

1. Ask the minimum questions that reduce the highest-value uncertainty (not a fixed form).
2. Record evidence as `EVD-*` under `knowledge/evidence/`.
3. Record insights as `INS-*` when interpreting evidence.
4. Capture assumptions as `ASM-*` explicitly (never as facts).
5. Update `business/problem.md` and related placeholders only with supported or clearly marked `_TBD_` content.
6. Maintain `validation/open-questions.md`.

## Human gates

- None required for recording evidence/assumptions
- Approval required before treating proposals as decisions

## Outputs

- Evidence, insights, assumptions, open questions
- Progress toward `PROBLEM_DEFINED`

## Next state

`PROBLEM_DEFINED` when problem and who experiences it are defined enough to proceed
