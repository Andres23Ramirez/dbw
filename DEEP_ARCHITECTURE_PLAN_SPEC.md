# Deep Architecture Plan Specification

**Normative specification of the Deep Architecture Plan (DAP) methodology.**

Version: 0.2  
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

## 6. Delivery shape first, then stack profiles

Stored in [`.dap/defaults.yaml`](.dap/defaults.yaml).

**This template is delivery-agnostic.** Agents must not assume a web app.

### Step 1 — Initiative kind

| Kind | Meaning |
|------|---------|
| `web_app` | Browser UI (+ usually API) |
| `api_only` | API / backend service only |
| `mobile_app` | Mobile (iOS/Android) |
| `multiplatform` | e.g. mobile + web + shared API |
| `desktop_app` | Desktop |
| `cli_tool` | CLI |
| `library_sdk` | Library / SDK |
| `other` | Agent proposes; human confirms |

Shown default for convenience: `web_app` — always confirm or change.

### Profiles

After kind is chosen, only that profile’s steps and defaults apply (examples):

| Kind | Typical defaults |
|------|------------------|
| `web_app` | NestJS, Next.js, PostgreSQL, Tailwind, Fly.io, Vercel |
| `api_only` | NestJS, PostgreSQL, Fly.io (no web UI) |
| `mobile_app` | NestJS, Expo/React Native, PostgreSQL, Fly.io, EAS |
| `multiplatform` | NestJS + Expo + Next.js + PostgreSQL + Fly/Vercel/EAS |

Monorepo tool, ORM, auth, testing, CI remain **recommend-then-confirm**.

Design system / client–server contracts are **required or N/A** per profile.

---

## 7. Wizard interaction model

Behave like a CLI installer:

1. **Always start with initiative kind.**
2. Load the matching profile; skip irrelevant steps.
3. Show each step’s **default**; offer accept / alternatives / recommend.
4. Record in `engineering/stack.md` (+ ADR when material).
5. Do not dump a multi-field form.

Example:

```text
Agent: Step 1 — Initiative kind
       Default: web_app
       [A] Accept  [B] multiplatform  [C] Recommend from DBP

Human: B

Agent: Profile=multiplatform. Next: repo shape (default monorepo)…
```

---

## 8. Artifacts (project state)

Under [`engineering/`](engineering/):

| Path | Role |
|------|------|
| `overview.md` | DAP summary |
| `stack.md` | Chosen stack |
| `architecture.md` | System architecture |
| `fe-be-contract.md` | Client↔server (web/mobile/desktop↔API) or N/A |
| `coding-standards.md` | Code style and structure |
| `design-system.md` | Visual / UI rules (or N/A for API/CLI/library) |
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

1. `initiative_kind` chosen and human-confirmed.
2. Stack choices for that profile recorded and human-confirmed.
3. Architecture overview exists (boundaries clear).
4. Client↔server contract exists if clients + API are in scope (or explicitly N/A).
5. Coding standards exist for chosen surfaces.
6. Design-system rules exist if UI is in scope (or explicitly N/A).
7. Deployment / distribution baseline exists for in-scope surfaces.
8. No critical open technical questions blocking scaffolding.
9. Explicit human approval.

---

## 11. Handoff to DWP

Provide:

- Approved DBP readiness (`validation/readiness.md`) + `dbp_version`
- Approved DAP readiness (`engineering/dap-readiness.md`) + `dap_version`
- Paths under `engineering/`
- Instruction: follow **official** DWP docs; do not invent DWP methodology

First recommended DWP plan:
- **Greenfield**: **scaffold foundation** (repo layout, apps/packages) before feature `REQ-*` implementation—unless human waives.
- **Brownfield**: **leveling / gap-closure plan** (tests, contract alignment, CI, structural debt deferred from `adoption-audit.md`) before or alongside new `REQ-*` features.

---

## 12. Existing-Repository Adoption (Brownfield DAP)

When DBW is integrated into an existing codebase ([`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md), [`.dap/workflows/audit-existing-codebase.md`](.dap/workflows/audit-existing-codebase.md)):

1. **Detect before asking**: Inspect manifests, directory layout, entrypoints, schemas, APIs, UI tokens, tests, CI, and deploy configs first; infer `initiative_kind` and actual stack (*as-is*).
2. **Wizard becomes As-Is + Gap confirmation**: Present detected choices per profile step so the human confirms what is **official baseline (*keep*)**, what is **accidental drift**, and what is **missing (*gap*)**—instead of asking greenfield defaults from scratch.
3. **Populate `engineering/*` honestly**: Distinguish implemented reality from target gaps; record `ADR-001` summarizing the adopted baseline when helpful.
4. **Bounded hygiene adjustments**: With explicit human approval, apply non-invasive baseline hygiene (`AGENTS.md` merge, `.gitignore`, `.env.example`, missing linter/config stubs). Defer substantive code refactors to DWP.

---

## 13. Agent constitution (DAP)

1. Never invent business decisions; escalate to DBP.
2. Never skip the wizard and silently assume a stack.
3. Prefer defaults; state them explicitly; wait for accept/override. Never skip `initiative_kind` or assume web.
4. Recommend undecided items with brief rationale tied to DBP constraints when possible.
5. Document material choices as ADRs.
6. Do not start feature coding under the guise of DAP (scaffolding docs/layout or human-approved brownfield hygiene only).
7. Do not rewrite official DWP.
8. Keep human-iteration DAP docs bilingual (ES+EN); agents use English only.
9. Never declare `READY_FOR_DWP` with critical blockers or without human approval.

---

## Related

- DBP: [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md)
- Existing-repo adoption: [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md)
- DWP official: [deepworkplan.com](https://deepworkplan.com/)
- Defaults: [`.dap/defaults.yaml`](.dap/defaults.yaml)
- Workflows: [`.dap/workflows/`](.dap/workflows/)
