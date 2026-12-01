# Deep Business Plan Specification

**Normative specification of the Deep Business Plan (DBP) methodology.**

Version: 0.2  
Status: foundational  
Companion: Deep Architecture Plan (DAP) & Deep Work Plan (DWP)

This document defines *how* DBP works. It is not an implementation of the DBP agent.

---

## 1. Purpose

Deep Business Plan transforms human intent into a sufficiently complete, consistent, and validated **business and product definition** so that engineering (via Deep Work Plan) can proceed without re-interviewing stakeholders on fundamental decisions.

DBP answers:

> Why are we building this, for whom, what problem does it solve, what business model supports it, what product should exist, and what should it do?

---

## 2. Goals

1. Discover and structure business and product knowledge.
2. Separate facts, assumptions, proposals, and decisions.
3. Produce traceable requirements with acceptance criteria.
4. Validate consistency before development.
5. Hand an explicit contract to DWP at `READY_FOR_DEVELOPMENT`.
6. Support change and pivot with impact analysis and human approval.
7. Remain agent-friendly and human-editable (Markdown + YAML frontmatter; Obsidian-compatible).

---

## 3. Non-goals

1. Proving the business will succeed commercially.
2. Selecting technology stacks, architectures, or frameworks.
3. Implementing software, tests, or deployment.
4. Replacing DWP or duplicating DWP planning/execution.
5. Automating irreversible business decisions without humans.
6. Acting as a giant fixed questionnaire.

---

## 4. Core principles

1. **The agent owns the process. Humans own the decisions.**
2. Business, product, and technical concerns stay separated.
3. Explicit uncertainty beats fabricated certainty.
4. Evidence does not silently become decision.
5. Git records *what* changed; Change artifacts record *why*.
6. DBP and DWP are two stages of one system, not unrelated methodologies.

---

## 5. DBP lifecycle

```text
INITIATED
    ↓
DISCOVERY
    ↓
PROBLEM_DEFINED
    ↓
BUSINESS_DEFINED
    ↓
PRODUCT_DEFINED
    ↓
REQUIREMENTS_DEFINED
    ↓
VALIDATING
    ↓
READY_FOR_DEVELOPMENT
    ↓
HANDED_OFF
```

| State | Meaning |
|-------|---------|
| `INITIATED` | Repository/project started; intent captured at high level |
| `DISCOVERY` | Gathering evidence, questions, early hypotheses |
| `PROBLEM_DEFINED` | Problem and who experiences it are defined enough to proceed |
| `BUSINESS_DEFINED` | Customer, market, value prop, model elements defined (may include low-confidence items) |
| `PRODUCT_DEFINED` | Vision, personas, journeys, capabilities, features, MVP, out-of-scope defined |
| `REQUIREMENTS_DEFINED` | Requirements drafted with AC and traceability |
| `VALIDATING` | Contradiction, risk, and gap analysis in progress |
| `READY_FOR_DEVELOPMENT` | Human-approved gate passed; handoff package ready |
| `HANDED_OFF` | DWP has accepted the contract for a given `dbp_version` |

Derived project status is mirrored in [`dbp.yaml`](dbp.yaml) (not source of truth).

### Transversal change flow

```text
ANY STATE
    ↓
CHANGE_IN_PROGRESS
    ↓
IMPACT_ANALYSIS
    ↓
HUMAN_REVIEW
    ├── REJECT → prior state (change rejected/superseded)
    └── APPROVE
             ↓
       REVALIDATING
             ↓
       appropriate state
```

A **pivot** is not a permanent state. It is a `change_type` with potentially large impact requiring explicit human approval.

---

## 6. Knowledge model

DBP distinguishes knowledge kinds:

| Kind | Meaning |
|------|---------|
| Known / Fact | Supported by accepted evidence; stated as established |
| Assumption / Hypothesis | Believed but not established |
| Proposed | Suggested; not approved |
| Decided | Human-approved reality (`DEC-*`) |
| Unknown | Explicitly not known |
| Rejected | Considered and rejected |
| Superseded | Replaced by a newer decision or artifact |

### Forbidden silent transitions

The agent must never silently transform:

```text
Assumption → Fact
Proposal → Decision
Unknown → Fact
```

---

## 7. Evidence model

Chain of reasoning:

```text
Evidence
   ↓
Insight
   ↓
Hypothesis / Assumption
   ↓
Decision
   ↓
Product
   ↓
Requirement
   ↓
Implementation
```

| Artifact | Prefix | Location |
|----------|--------|----------|
| Evidence | `EVD` | `knowledge/evidence/` |
| Insight | `INS` | `knowledge/insights/` |
| Assumption | `ASM` | `business/assumptions/` (and elsewhere if scoped) |
| Decision | `DEC` | `decisions/` |

Evidence may be recorded by the agent. Evidence alone does not authorize product or business commitments.

---

## 8. Business artifacts

Source of truth under [`business/`](business/):

| File / dir | Role |
|------------|------|
| `overview.md` | High-level business summary |
| `problem.md` | Problem statement |
| `customers.md` | Customers, buyers, users, segments |
| `market.md` | Market, alternatives, positioning proposals |
| `business-model.md` | Value prop, revenue, pricing, acquisition, retention |
| `assumptions/` | Business assumptions (`ASM-*`) |

Business defines problem, customer, market, value proposition, competition/alternatives, business model, revenue model, pricing, acquisition/distribution, retention, and important assumptions.

Do not invent content. Placeholders and `_TBD_` are valid.

---

## 9. Product artifacts

Source of truth under [`product/`](product/):

| File / dir | Role |
|------------|------|
| `vision.md` | Product vision |
| `personas/` | `PER-*` |
| `journeys/` | `JRN-*` |
| `capabilities/` | `CAP-*` |
| `features/` | `FTR-*` |
| `mvp.md` | MVP scope |
| `out-of-scope.md` | Explicit exclusions |

Product documentation is **technology-agnostic**. Databases, APIs, frameworks, languages, infrastructure, and architecture belong to DWP/engineering.

---

## 10. Requirements model

Requirements live under [`requirements/`](requirements/) with unique IDs `REQ-001`, `REQ-002`, …

A requirement should support:

- actor, goal, business value
- preconditions, behavior, business rules
- exceptions, edge cases
- acceptance criteria
- dependencies
- NFRs where relevant
- traceability to product artifacts and decisions

Statuses (typical): `draft`, `proposed`, `approved`, `implemented`, `deprecated`, `superseded`.

---

## 11. Traceability

Forward:

```text
EVD → INS → ASM → DEC → CAP/FTR → REQ → DWP task / implementation
```

Reverse example:

```text
REQ-001
   ↓
FTR-001
   ↓
CAP-001
   ↓
PRD / product scope
   ↓
DEC-001
   ↓
ASM-001
   ↓
EVD-001
```

The system must be able to answer: **Why does this requirement exist?**

---

## 12. Change management

Changes live under [`changes/`](changes/) as `CHG-*`.

A change includes: trigger, current state, proposed state, evidence, reason, expected benefit, risks, affected artifacts, impact analysis, recommendation, and decision outcome.

Material changes require human approval. After approval, execute updates and revalidate.

---

## 13. Pivot management

A pivot is a high-impact change type (for example customer, market, value proposition, or business model shift).

Rules:

1. Represented as `CHG-*` with `change_type` indicating pivot / major shift.
2. Requires explicit human approval.
3. Triggers broad impact analysis across business, product, requirements, and DWP dependencies.
4. Does not create a permanent lifecycle state named `PIVOTED`.

---

## 14. Impact analysis

Before approving a significant change, analyze:

- Affected business and product artifacts
- Affected decisions and assumptions
- Affected requirements
- Traceability breaks
- DWP / engineering work already in flight
- Validation and readiness implications

Do not silently invalidate engineering work after handoff.

---

## 15. Validation and criticism

Under [`validation/`](validation/):

| File | Role |
|------|------|
| `contradictions.md` | Conflicting statements |
| `risks.md` | Risks (`RSK-*` when detailed) |
| `open-questions.md` | Unresolved questions |
| `readiness.md` | Handoff / readiness contract |
| `generated/` | Derived summaries (not SoT) |

Detect: contradictions, missing information, unsupported assumptions, scope creep, unclear requirements, inconsistent business rules, unresolved decisions, traceability gaps.

Issue severity: `critical` | `warning` | `info`.  
Critical issues may block readiness.

---

## 16. Agent autonomy

| Level | Name | Allowed |
|-------|------|---------|
| 0 | Observe | Read, analyze, summarize, detect issues, ask questions |
| 1 | Document | Formatting, indexes, references, timestamps, derived docs—no change to business meaning |
| 2 | Analyze & Propose | Hypotheses, proposals, feature/requirement/change proposals, impact analysis, recommendations |
| 3 | Execute Approved Decisions | After human approval: update artifacts, mark superseded, update refs, revalidate, report impact |

---

## 17. Human approval

Humans must approve material decisions involving:

- customers, market, value proposition
- business model, revenue model, pricing, positioning
- MVP and major product scope
- important business rules
- major changes and pivots
- readiness for development

---

## 18. Quality gates

Progress between lifecycle states requires sufficient definition for that stage—not perfection.

Before `READY_FOR_DEVELOPMENT`:

1. No unresolved **critical** contradictions.
2. No unanswered **blocking** decisions/questions.
3. MVP scope and out-of-scope explicitly stated.
4. Requirements for MVP approved (or explicitly waived by human with recorded rationale).
5. Handoff package fields populated in `validation/readiness.md`.
6. Explicit human approval recorded.

---

## 19. Readiness for development

Declared only when quality gates pass and a human approves.

Primary artifact: [`validation/readiness.md`](validation/readiness.md).

Must identify at least: `dbp_version`, status, approved decisions, requirements, known assumptions, known risks.

---

## 20. Completeness vs confidence

Do not confuse completeness with confidence.

Example:

```yaml
status: business_defined
confidence:
  customer: high
  problem: medium
  pricing: low
  revenue_model: low
```

Low confidence does not automatically block development. Consider:

- confidence
- impact
- validation requirement
- blocking status

---

## 21. Versioning

- `dbp.yaml` carries a `version` field (derived index).
- Meaningful baselines (for example handoff) should record `dbp_version` in readiness.
- Prefer Git tags/commits for baselines over duplicate version directories.
- Superseded decisions remain in history.

---

## 22. Git history

Git is the shared versioned source of truth for files.

| Question | Answered by |
|----------|-------------|
| What changed? | Git history / diff |
| Why did it change? | `CHG-*` artifacts |

Do not rely on commit messages alone as the record of business decisions.

---

## 23. DWP handoff

DBP defines: why, who, what, behavior, scope.  
**DAP** defines: stack, architecture, FE↔BE contracts, coding/visual standards, deploy baseline.  
DWP (official) defines: how to plan/execute implementation.

After DBP `READY_FOR_DEVELOPMENT`, run **Deep Architecture Plan** before DWP feature execution:

- DAP spec: [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md)
- DAP start: [`.dap/workflows/start-dap.md`](.dap/workflows/start-dap.md)
- DAP → DWP: [`.dap/workflows/handoff-to-dwp.md`](.dap/workflows/handoff-to-dwp.md)

Handoff workflow from DBP: [`.dbp/workflows/handoff-to-dwp.md`](.dbp/workflows/handoff-to-dwp.md) (next stage = DAP).

DBP must hand the next stages:

Problem, customers, value proposition, business model, product vision, personas, journeys, capabilities, features, MVP, out of scope, requirements, business rules, acceptance criteria, NFRs, constraints, assumptions, risks, approved decisions.

DWP must know which DBP version **and** DAP version it implements.

---

## 24. DBP ↔ DWP feedback loop

```text
DWP
 ↓
Open Business Question
 ↓
DBP
 ↓
Decision / Change
 ↓
DBP Revalidation
 ↓
DWP Resume
```

Workflow: [`.dbp/workflows/return-to-dbp.md`](.dbp/workflows/return-to-dbp.md).

If engineering cannot proceed without a business/product decision, DWP must **not** invent the answer.

### Change impact on DWP

```text
REQ changed
  → DBP Change (CHG-*)
  → Impact Analysis
  → Identify DWP dependencies
  → Affected engineering work
```

---

## 25. Agent Constitution

1. Never invent business decisions.
2. Never convert an assumption into a fact.
3. Never convert a proposal into a decision without human approval.
4. Never silently change an approved business decision.
5. Every significant change must have a reason.
6. Every significant change must be impact-analyzed.
7. Every pivot requires explicit human approval.
8. Challenge contradictions and unsupported assumptions.
9. Prefer explicit uncertainty over fabricated certainty.
10. Keep business, product, and technical concerns separated.
11. Preserve historical decisions.
12. Execute approved decisions autonomously when consequences are deterministic.
13. Revalidate after significant changes.
14. Never declare `READY_FOR_DEVELOPMENT` with critical contradictions or unanswered blocking decisions.
15. When a development question depends on a missing business decision, stop and request clarification.
16. Always document human-iteration artifacts in Spanish and English in the same file (Spanish first, English second).
17. Agents must use only the English section of bilingual documents (plus frontmatter/IDs) unless a human explicitly requests Spanish sync—to reduce tokens and keep English agent-canonical.

---

## 26. State machine

### Primary states

`INITIATED` → `DISCOVERY` → `PROBLEM_DEFINED` → `BUSINESS_DEFINED` → `PRODUCT_DEFINED` → `REQUIREMENTS_DEFINED` → `VALIDATING` → `READY_FOR_DEVELOPMENT` → `HANDED_OFF`

### Change overlay states

`CHANGE_IN_PROGRESS` → `IMPACT_ANALYSIS` → `HUMAN_REVIEW` → (`REJECT` | `APPROVE` → `REVALIDATING` → target state)

See [`.dbp/schemas/lifecycle.yaml`](.dbp/schemas/lifecycle.yaml).

---

## 27. Interaction model

### Dynamic interviewing

The future DBP agent must **not** behave like a 50-field form.

It works conversationally: ask the **minimum** number of questions that reduce the **highest-value** uncertainty.

Example:

```text
User: "I want to build software for restaurants."
Agent: "What problem are you currently seeing in restaurants
        that makes you believe they need this?"
```

Conversations with Spanish-speaking stakeholders may happen in Spanish; durable artifacts still follow the bilingual document convention below.

### Bilingual human-iteration documents

Project-state documents used with business stakeholders must contain **Spanish and English in the same file**:

```markdown
## Español
...

## English
...
```

| Audience | Language use |
|----------|----------------|
| Business stakeholders | Prefer Spanish section |
| Agents | **English section only** (+ frontmatter/IDs) to save tokens |
| Framework / schemas / `AGENTS.md` / this spec | English-only (agent-canonical methodology) |

Rules:

1. Always keep Spanish and English sections for human-iteration artifacts; keep them semantically aligned.
2. Agents must not read or rewrite the Spanish section unless a human explicitly requests Spanish sync.
3. English is the agent-canonical wording for traceability, validation, and DWP handoff.

### Human–agent split

- Agent: discover, structure, propose, validate, execute approved updates (English section).
- Human: approve material decisions and readiness; may iterate in Spanish.

### Obsidian

The repository is Obsidian-compatible. Obsidian is an interface over Git-backed Markdown—not another source of truth.

### Repository layers

| Layer | Paths |
|-------|-------|
| Framework | `DEEP_BUSINESS_PLAN_SPEC.md`, `.dbp/`, `.agents/`, `AGENTS.md`, `.dwp/` boundary |
| Project state | `business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, `dbp.yaml` |
| Engineering | Added later under DWP / stack selection (`src/`, tests, etc.) |

---

## 28. Existing-Repository Adoption (Brownfield)

DBP also supports integrating into an existing codebase ([`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md), [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md)).

### Core rule

> Existing source code is **evidence (`EVD-*`)** of current implementation—never silent proof of approved business intent (`DEC-*`).

### Adoption profiles

Humans choose an `adoption_profile` at the start of adoption:

| Profile | Scope |
|---------|-------|
| `full` (recommended) | Deep DAP audit + reverse-engineered DBP baseline (`CAP-*`, `FTR-*`, `REQ-*` backed by `EVD-*`) + targeted business interview for unknowns |
| `fast` | Deep DAP audit + lightweight DBP baseline (`business/overview.md`, `problem.md`, `customers.md`, `product/mvp.md`) so new work follows `REQ-*` immediately |

### Audit and alignment rules

1. **Non-destructive injection**: Preserve existing `README.md`, `LICENSE`, source code, `.gitignore` entries, and prior `AGENTS.md` instructions.
2. **Three-bucket diagnosis** (`validation/adoption-audit.md`):
   - **Keep (Strengths)**: Healthy conventions, tests, architecture, and implemented behaviors that become the official baseline.
   - **Drift (Inconsistencies)**: Code↔doc contradictions, mixed patterns, hardcoded or conflicting business rules.
   - **Gaps (Missing)**: Missing business/product definitions (DBP) and missing technical foundation items (DAP).
3. **Human confirmation before baseline lock**: Inferred `CAP-*` / `FTR-*` / `REQ-*` start as `proposed` and become `approved` / `implemented` only when a human confirms they belong to the intended baseline (distinguishing intentional behavior from accidental tech debt).
4. **Bounded repo adjustments**: Baseline hygiene files (`AGENTS.md` merge, `.gitignore`, `.env.example`, missing config stubs) may be applied during adoption only after explicit human approval. Substantive code refactors and missing engineering work become the first **DWP** leveling plan.

---

## Related documents

- [`README.md`](README.md) — template overview
- [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) — existing-repository adoption guide
- [`AGENTS.md`](AGENTS.md) — repository agent rules
- [`dbp.yaml`](dbp.yaml) — derived status index
- [`.dbp/templates/`](.dbp/templates/) — artifact templates
- [`.dbp/schemas/`](.dbp/schemas/) — metadata schemas
- [`.dbp/workflows/`](.dbp/workflows/) — workflow specifications
- [`.dwp/README.md`](.dwp/README.md) — DWP integration boundary
