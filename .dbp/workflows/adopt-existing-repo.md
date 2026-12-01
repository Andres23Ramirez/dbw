# Workflow: adopt-existing-repo

## Purpose

Integrate Deep Business Work (**DBP → DAP → DWP**) into an **existing repository with code** (*brownfield*), audit what works well vs what is missing, reconstruct the technical and product baseline with human confirmation, and adjust the repo so ongoing development follows DBW cleanly.

## Core rule

> **Existing code is evidence (`EVD-*`) and technical *as-is* state—never silent business approval (`DEC-*`).**

Do not overwrite the project’s `README.md`, `LICENSE`, source code, or prior `AGENTS.md` without preserving existing content and obtaining human confirmation.

## Preconditions

- Framework files installed non-destructively (via [`scripts/adopt-repo.sh`](../../scripts/adopt-repo.sh) or manual/agent copy per [`ADOPT_EXISTING_REPO.md`](../../ADOPT_EXISTING_REPO.md))
- Humans available to confirm baseline decisions and approve repo adjustments

---

## Step 1 — Choose adoption profile (wizard Step 1, always ask first)

Ask the human a single clear question before scanning deeply:

| Profile | Meaning | Best when |
|---------|---------|-----------|
| `full` *(Recommended default)* | Deep DAP audit + reverse-engineered DBP inventory (`CAP-*`, `FTR-*`, `REQ-*` backed by codebase `EVD-*`) + targeted business interview | You want full end-to-end traceability over existing and future product behavior |
| `fast` | Deep DAP audit + lightweight DBP baseline (`business/overview.md`, `problem.md`, `customers.md`, `product/mvp.md`) so **new** features use `REQ-*` immediately | Mature codebase where you want immediate governance without backfilling every historical `REQ-*` |

Record `mode: brownfield` and `adoption_profile: full | fast` in [`dbp.yaml`](../../dbp.yaml) and `mode: brownfield` in [`engineering/dap.yaml`](../../engineering/dap.yaml).

---

## Step 2 — Audit the repository (Observe & Propose, Autonomy 0–2)

Run the technical scan in [`.dap/workflows/audit-existing-codebase.md`](../../.dap/workflows/audit-existing-codebase.md) alongside a product/docs scan:

1. **Inspect repository signals** (read-only):
   - Manifests & lockfiles (`package.json`, `pnpm-workspace.yaml`, `turbo.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pubspec.yaml`, etc.)
   - Directory layout, entrypoints, modules, routes/controllers, UI screens/components, CLI commands, or exported SDK APIs
   - Data layer (ORM schemas, migrations, models), auth, validation, error handling
   - Automated tests, linters/formatters, CI workflows (`.github/workflows/`, etc.), Docker/deploy configs (`fly.toml`, `vercel.json`, `eas.json`, Terraform/K8s, etc.)
   - Existing docs (`README.md`, `docs/`, ADRs, OpenAPI specs) and existing agent instructions (`AGENTS.md`, `.dbp/imported/AGENTS.pre-dbw.md`, `CLAUDE.md`, `.cursorrules`)
2. **Record codebase evidence**:
   - Create one or more `EVD-*` artifacts under `knowledge/evidence/` summarizing concrete repo facts (paths, manifests, endpoints, schemas, test/CI setup).
3. **Write the diagnosis in `validation/adoption-audit.md`** (from [`.dbp/templates/adoption-audit.md`](../templates/adoption-audit.md), English section canonical, sync Spanish when presenting to Spanish-speaking stakeholders):
   - **What works well (*Keep*)**: solid patterns, stack choices, architecture boundaries, tests, CI, and working flows to codify as the official baseline.
   - **Inconsistencies & drift (*Drift*)**: doc↔code mismatches, mixed patterns, duplicated/conflicting rules, or coupled modules.
   - **What is missing (*Gaps*)**: missing DAP foundation items and missing DBP business/product clarity.
   - **Adjustment split**:
     - *Bucket A — Immediate baseline hygiene* (safe docs/config adjustments to apply now if approved).
     - *Bucket B — DWP leveling backlog* (code refactors, missing test suites, contract migrations, feature fixes).

---

## Step 3 — Human audit review & high-value questions

Present a concise summary of `validation/adoption-audit.md` and ask **only the minimum high-value questions** that code cannot answer:

1. Confirm `initiative_kind` and whether detected stack/patterns are **intentional baseline** vs **legacy to replace**.
2. Ask missing business/product fundamentals (target customer, core problem, business/revenue model, what is intentionally out of scope).
3. Confirm which *Bucket A* immediate baseline adjustments the human wants applied now vs deferred.

Never dump a giant questionnaire; group into 3–5 high-leverage questions.

---

## Step 4 — Reconstruct DAP & DBP baseline

### 4A. DAP (`engineering/*`) — both `full` and `fast`

Follow [`.dap/workflows/audit-existing-codebase.md`](../../.dap/workflows/audit-existing-codebase.md) to populate:

- [`engineering/overview.md`](../../engineering/overview.md) and [`engineering/stack.md`](../../engineering/stack.md) (*as-is* confirmed choices + `N/A` per profile)
- [`engineering/architecture.md`](../../engineering/architecture.md) (current module boundaries + noted drift)
- [`engineering/fe-be-contract.md`](../../engineering/fe-be-contract.md) (actual client↔server rules or `N/A`)
- [`engineering/coding-standards.md`](../../engineering/coding-standards.md) and [`engineering/design-system.md`](../../engineering/design-system.md) (codifying existing good conventions + agreed standards, or `N/A`)
- [`engineering/deployment.md`](../../engineering/deployment.md) (current deploy/distribution topology + env baseline)
- `engineering/adrs/ADR-001-adopted-baseline.md` capturing the adopted technical baseline and known technical debt deferred to DWP

### 4B. DBP (`business/*`, `product/*`, `requirements/*`)

- **Common to `full` and `fast`**:
  - Populate `business/overview.md`, `business/problem.md`, `business/customers.md`, `business/business-model.md` using human-confirmed facts (`DEC-*` when approved) and explicit `ASM-*` / `_TBD_` where still uncertain.
  - Populate `product/vision.md`, `product/mvp.md` (representing current active product baseline), and `product/out-of-scope.md`.
  - Record contradictions, risks (`RSK-*`), and remaining non-blocking questions under `validation/`.
- **Additional in `full` profile**:
  - Extract current capabilities (`CAP-*`), features (`FTR-*`), and baseline requirements (`REQ-*`) from code evidence (`EVD-*`).
  - Mark extracted `REQ-*` as `proposed` until the human confirms the behavior is intentional; once confirmed, mark `implemented` (for already-working behavior) or `approved` (if gaps remain for DWP).

---

## Step 5 — Adjust the repository (Autonomy 3, only after human approval)

Apply **only** the *Bucket A* adjustments explicitly approved by the human:

1. **`AGENTS.md` unification**:
   - Merge any pre-existing repo instructions (`.dbp/imported/AGENTS.pre-dbw.md` or top of `AGENTS.md`) with DBW rules and actual stack commands (build, lint, test, folder conventions) so there is a single coherent `AGENTS.md`.
2. **Baseline hygiene files** (as approved):
   - `.gitignore` entries (`.dwp/plans/`, `.dwp/drafts/`, `tmp/`, `.env` rules)
   - `.env.example` (variable names only—never copy real secrets)
   - Missing non-breaking config stubs if explicitly requested by the human
3. **Preserve production code stability**:
   - Do **not** perform broad code refactors during adoption. Put *Bucket B* items into the DWP leveling backlog inside `validation/adoption-audit.md` and `engineering/open-questions.md` (or as `REQ-*` / technical debt items).

Update derived indexes [`dbp.yaml`](../../dbp.yaml) and [`engineering/dap.yaml`](../../engineering/dap.yaml).

---

## Step 6 — Validate, approve readiness, and hand off to DWP

1. Run [`.dbp/workflows/validate.md`](validate.md) and [`.dap/workflows/validate-dap.md`](../../.dap/workflows/validate-dap.md).
2. Mark `validation/adoption-audit.md` as `status: baseline_approved` upon human sign-off.
3. Complete and obtain human approval on:
   - [`validation/readiness.md`](../../validation/readiness.md) → `ready_for_development`
   - [`engineering/dap-readiness.md`](../../engineering/dap-readiness.md) → `ready_for_dwp`
4. Hand off via [`.dap/workflows/handoff-to-dwp.md`](../../.dap/workflows/handoff-to-dwp.md):
   - Install/use official DWP ([deepworkplan.com/init.md](https://deepworkplan.com/init.md)) if not already installed.
   - **Recommended first DWP plan**: execute the prioritized *Bucket B* **Repo Leveling Plan** from `validation/adoption-audit.md`, then proceed with new `REQ-*` feature plans.
