# Deep Architecture Plan Specification

**Normative specification of the Deep Architecture Plan (DAP) methodology.**

Version: 0.1  
Status: foundational  

DAP sits between Deep Business Plan (DBP) and Deep Work Plan (DWP):

```text
DBP (what / why)
  → human approval READY_FOR_DEVELOPMENT
  → DAP (how we will build — stack, architecture, contracts, standards)
  → human approval READY_FOR_DWP
  → DWP (execute plans / implement) — official DWP docs only
```

---

## 1. Purpose

Transform an approved DBP contract into an explicit, human-approved **engineering foundation** so coding agents do not invent stack, architecture, FE↔BE contracts, coding style, visual rules, or deploy topology while implementing features.

---

## 2. Goals

1. Choose and document the technical stack (wizard-style, with defaults).
2. Define system architecture and module boundaries.
3. Define FE↔BE integration contracts.
4. Define coding standards and repo conventions.
5. Define visual / design-system rules when UI exists.
6. Define deployment and environment baseline.
7. Produce ADRs for material tech decisions.
8. Hand DWP a clear foundation + DBP requirements (`REQ-*`).

---

## 3. Non-goals

1. Replacing or rewriting official DWP methodology.
2. Re-opening business/product decisions (those return to DBP).
3. Implementing feature code (that is DWP).
4. Proving commercial viability (DBP concern).

---

## 4. Core principles

1. **The agent owns the process. Humans own the decisions.** (Same as DBP.)
2. Prefer **defaults** and recommend alternatives; do not silently lock stack without confirmation.
3. Wizard UX: one question (or small step) at a time — like a CLI installer.
4. Keep DAP outputs technology-explicit; keep DBP technology-agnostic.
5. DWP must not start feature implementation until DAP readiness is approved (unless human explicitly waives with recorded rationale).
6. Official DWP remains the source of truth for execution methodology.

---

## 5. Lifecycle

```text
DAP_INITIATED
    ↓
STACK_WIZARD
    ↓
STACK_DEFINED
    ↓
ARCHITECTURE_DEFINED
    ↓
CONTRACTS_DEFINED
    ↓
STANDARDS_DEFINED
    ↓
DEPLOYMENT_DEFINED
    ↓
VALIDATING
    ↓
READY_FOR_DWP
    ↓
HANDED_OFF_TO_DWP
```

Human approval is required before `READY_FOR_DWP`.

---

## 6. Default stack (this template)

Stored in [`.dap/defaults.yaml`](.dap/defaults.yaml). Humans may override any step.

| Decision | Default | Common alternatives |
|----------|---------|---------------------|
| Repo shape | `monorepo` | `polyrepo` |
| Backend | `nestjs` | `fastapi`, other |
| Frontend | `nextjs` | `remix`, other |
| Database | `postgresql` | `mongodb` |
| Styling | `tailwindcss` | CSS modules, other |
| Backend deploy | `fly.io` | Railway, other |
| Frontend deploy | `vercel` | Netlify, Cloudflare, other |

Items without a fixed default (monorepo tool, ORM, auth, testing, API style, CI) are **agent-recommended** during the wizard and require human confirm/override.

---

## 7. Wizard interaction model

Behave like a CLI installer:

1. Show current step name and **default**.
2. Offer accept default / choose alternative / ask recommendation.
3. Record choice in `engineering/stack.md` and ADR when material.
4. Proceed to next step. Do not dump a 20-field form.

Example:

```text
Agent: Step 2/7 — Backend framework
       Default: NestJS
       [A] Accept  [B] Alternatives  [C] Recommend for our DBP

Human: A

Agent: Recorded backend=nestjs. Next: Frontend (default Next.js)…
```

---

## 8. Artifacts (project state)

Under [`engineering/`](engineering/):

| Path | Role |
|------|------|
| `overview.md` | DAP summary |
| `stack.md` | Chosen stack |
| `architecture.md` | System architecture |
| `fe-be-contract.md` | FE↔BE integration rules |
| `coding-standards.md` | Code style and structure |
| `design-system.md` | Visual / UI rules |
| `deployment.md` | Deploy and environments |
| `adrs/` | Architecture Decision Records |
| `open-questions.md` | Unresolved tech questions |
| `dap-readiness.md` | Gate to DWP |
| `dap.yaml` | Derived status index |

---

## 9. Traceability

```text
DAP ADR / stack choice
  ← constraints from DBP NFRs / REQ-*
  → DWP tasks / scaffolding
```

If a tech choice requires a business decision, stop and use DBP `return-to-dbp`.

---

## 10. Quality gates before READY_FOR_DWP

1. Stack choices recorded and human-confirmed.
2. Architecture overview exists (boundaries clear).
3. FE↔BE contract exists if both FE and BE are in scope.
4. Coding standards exist.
5. Design-system rules exist if UI is in scope (or explicitly N/A).
6. Deployment baseline exists.
7. No critical open technical questions blocking scaffolding.
8. Explicit human approval.

---

## 11. Handoff to DWP

Provide:

- Approved DBP readiness (`validation/readiness.md`) + `dbp_version`
- Approved DAP readiness (`engineering/dap-readiness.md`) + `dap_version`
- Paths under `engineering/`
- Instruction: follow **official** DWP docs; do not invent DWP methodology

First recommended DWP plan: **scaffold foundation** (repo layout, apps/packages) before feature `REQ-*` implementation—unless human waives.

---

## 12. Agent constitution (DAP)

1. Never invent business decisions; escalate to DBP.
2. Never skip the wizard and silently assume a stack.
3. Prefer defaults; state them explicitly; wait for accept/override.
4. Recommend undecided items with brief rationale tied to DBP constraints when possible.
5. Document material choices as ADRs.
6. Do not start feature coding under the guise of DAP (scaffolding docs/layout only unless human asks).
7. Do not rewrite official DWP.
8. Keep human-iteration DAP docs bilingual (ES+EN); agents use English only.
9. Never declare `READY_FOR_DWP` with critical blockers or without human approval.

---

## Related

- DBP: [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md)
- DWP official: [deepworkplan.com](https://deepworkplan.com/)
- Defaults: [`.dap/defaults.yaml`](.dap/defaults.yaml)
- Workflows: [`.dap/workflows/`](.dap/workflows/)
