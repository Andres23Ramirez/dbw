# `.dwp/` — Deep Work Plan Working State

This directory is the **Deep Work Plan (DWP)** integration boundary.

## Ownership

After DWP is installed via its official onboarding flow ([deepworkplan.com/init.md](https://deepworkplan.com/init.md)), **DWP owns this directory**.

**Source of truth for DWP methodology:** official documentation only —

- [deepworkplan.com](https://deepworkplan.com/)
- [Methodology](https://deepworkplan.com/methodology)
- [Spec](https://deepworkplan.com/spec)
- [Kit](https://deepworkplan.com/kit)

Do **not** invent, modify, or rewrite DWP methodology, skills, or plan formats in this repository. Follow the official docs as published.

## Expected layout (after DWP install)

```text
.dwp/
├── README.md      # this file (committed)
├── plans/         # gitignored — finalized Deep Work Plans
└── drafts/        # gitignored — plan drafts in refinement
```

`plans/` and `drafts/` are working state, not source of truth for business decisions. They are listed in [`.gitignore`](../.gitignore).

## Where the DBP ↔ DWP contract lives

Committed handoff and feedback documentation lives outside invented DWP internals:

| Artifact | Role |
|----------|------|
| [`validation/readiness.md`](../validation/readiness.md) | Primary handoff contract |
| [`.dbp/workflows/handoff-to-dwp.md`](../.dbp/workflows/handoff-to-dwp.md) | Handoff workflow |
| [`.dbp/workflows/return-to-dbp.md`](../.dbp/workflows/return-to-dbp.md) | Feedback when engineering needs a business decision |
| [`.agents/dwp/README.md`](../.agents/dwp/README.md) | Rules for DWP agents regarding DBP |

## Rule

If a technical question depends on a missing business or product decision, DWP must **not** invent an answer. Open a return-to-DBP question instead.
