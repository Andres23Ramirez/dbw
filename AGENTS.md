# AGENTS.md — Deep Business Work Template

Preliminary repository rules for humans and agents.  
Normative methodology: [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md).

**Do not implement the full DBP agent from this file alone.** Detailed behavior will be refined later under [`.agents/dbp/`](.agents/dbp/).

When Deep Work Plan (DWP) onboarding is run later, **merge** engineering conventions into this file. Do **not** replace DBP rules.

New initiatives from this GitHub template: follow [`USE_THIS_TEMPLATE.md`](USE_THIS_TEMPLATE.md) and [`.dbp/workflows/init-project.md`](.dbp/workflows/init-project.md) before `start-dbp`.

Existing repositories adopting this framework (*brownfield*): follow [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) and [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md).

---

## Core principle

> The agent owns the process. Humans own the decisions.

---

## Language (bilingual documentation)

Human-facing project-state and iteration documents **must** include Spanish and English in the **same file**.

### Required structure

```markdown
# Title

> ES+EN | Agents: use the **English** section only.

## Español
...

## English
...
```

Spanish first (for business stakeholders), English second (canonical for agents).

### Rules

1. **Always document in Spanish and English** in the same document for human-iteration artifacts (`business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, `engineering/`, and templates under `.dbp/` / `.dap/`). Keep both sections semantically aligned when content changes.
2. **Agents must read and write only the English section** of bilingual documents (plus YAML frontmatter, IDs, and links). Do not load, summarize, or regenerate the Spanish section unless a human explicitly asks for a Spanish update. This reduces tokens and keeps English as the agent-canonical text.
3. Framework/agent normative docs (`AGENTS.md`, `DEEP_BUSINESS_PLAN_SPEC.md`, `DEEP_ARCHITECTURE_PLAN_SPEC.md`, `.dbp/schemas/`, `.dap/schemas/`) remain **English-only** for agent interpretation.
4. When an agent updates English content, it may leave a short note that Spanish needs sync—or update Spanish only if the human requested bilingual sync in that turn.

---

## Source of truth

| Concern | Location |
|---------|----------|
| Business | [`business/`](business/) |
| Product | [`product/`](product/) |
| Evidence / insights | [`knowledge/`](knowledge/) |
| Decisions | [`decisions/`](decisions/) |
| Changes (why) | [`changes/`](changes/) |
| Requirements | [`requirements/`](requirements/) |
| Validation / readiness | [`validation/`](validation/) |
| Engineering foundation (DAP) | [`engineering/`](engineering/) |
| Derived status index | [`dbp.yaml`](dbp.yaml), [`engineering/dap.yaml`](engineering/dap.yaml) — **not** SoT |
| Generated summaries | [`validation/generated/`](validation/generated/) — **not** SoT |
| Framework / methodology | [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md), [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md), [`.dbp/`](.dbp/), [`.dap/`](.dap/) |
| DWP working state | [`.dwp/`](.dwp/) (plans/drafts gitignored) |

Git is the versioned store. Obsidian may be used as an editor; it is not a second SoT.

---

## DBP / DAP / DWP boundaries

| DBP | DAP | DWP |
|-----|-----|-----|
| Why, who, what, behavior, scope | Stack, architecture, FE↔BE, standards, deploy baseline | Plan/execute implementation (official DWP) |
| Business + product + requirements | `engineering/` foundation | Code, tests, DWP plans |
| Approves ready for development | Approves ready for DWP | Consumes DBP + DAP contracts |

Do not put databases, APIs, frameworks, languages, or infrastructure into DBP product docs.  
Do not start feature coding in DAP (wizard + docs; optional scaffold only if human asks).  
Do not invent stack silently — run the DAP wizard with defaults from [`.dap/defaults.yaml`](.dap/defaults.yaml).  
**Do not assume a web app** — always choose `initiative_kind` first (`web_app`, `api_only`, `mobile_app`, `multiplatform`, …).

### Official DWP is the source of truth for DWP

- Canonical docs: [deepworkplan.com](https://deepworkplan.com/), [init.md](https://deepworkplan.com/init.md), [methodology](https://deepworkplan.com/methodology), [spec](https://deepworkplan.com/spec), [kit](https://deepworkplan.com/kit).
- Agents **must follow** official DWP documentation for planning/execution behavior.
- **Do not invent, modify, or rewrite** DWP methodology inside this repository.
- This repo owns DBP, DAP, and the **DBP → DAP → DWP** contracts — not a fork of DWP.
- When DWP onboarding merges into `AGENTS.md`, keep DBP/DAP rules; do not replace official DWP with a local fork.

See [`.agents/dwp/`](.agents/dwp/), [`.agents/dap/`](.agents/dap/).

---

## Forbidden behaviors

1. Invent business decisions.
2. Convert assumption → fact or proposal → decision without human approval.
3. Silently change an approved decision.
4. Declare `READY_FOR_DEVELOPMENT` with critical contradictions or blocking unanswered decisions.
5. Answer missing business questions during engineering by guessing.
6. Invent or rewrite official Deep Work Plan methodology in this repository.
7. Skip DAP and invent architecture/stack/coding style while implementing features.
8. Declare `READY_FOR_DWP` without human approval or with critical DAP blockers.

---

## Human approval required

Material decisions involving customers, market, value proposition, business model, revenue, pricing, positioning, MVP, major scope, important business rules, major changes, pivots, and readiness for development.

---

## Traceability

Prefer explicit IDs and links:

```text
REQ-* → FTR-* → CAP-* → DEC-* → ASM-* → EVD-*
```

DWP tasks should reference `REQ-*`.

---

## Validation

Before readiness, review:

- [`validation/contradictions.md`](validation/contradictions.md)
- [`validation/risks.md`](validation/risks.md)
- [`validation/open-questions.md`](validation/open-questions.md)
- [`validation/readiness.md`](validation/readiness.md)

Severity: `critical` | `warning` | `info`. Critical may block readiness.

---

## Handoff

1. Complete DBP validation and human approval → [`validation/readiness.md`](validation/readiness.md).
2. Run DAP wizard and foundation docs → [`engineering/dap-readiness.md`](engineering/dap-readiness.md).
3. Hand off to official DWP → [`.dap/workflows/handoff-to-dwp.md`](.dap/workflows/handoff-to-dwp.md).
4. If engineering needs a business decision, follow return-to-dbp workflows.

---

## Existing-repo adoption (brownfield)

When integrating DBW into a repository that already contains code ([`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md), [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md)):

1. **Non-destructive install**: Never overwrite existing project `README.md`, `LICENSE`, source code, or prior `AGENTS.md` (preserve prior rules and merge cleanly).
2. **Code is evidence (`EVD-*`), not silent business approval (`DEC-*`)**: Observe technical *as-is* state for DAP (`engineering/`) and extract product/requirement proposals for DBP, but require human confirmation before treating inferred behavior as approved product/business reality.
3. **Choose adoption profile first**: `full` (reconstructs DAP + DBP `CAP-*/FTR-*/REQ-*` baseline + business gaps) or `fast` (deep DAP audit + lightweight DBP summary so new work uses `REQ-*` immediately).
4. **Audit before adjusting**: Record what works well (*keep*), inconsistencies (*drift*), and missing pieces (*gaps*) in `validation/adoption-audit.md` (template: [`.dbp/templates/adoption-audit.md`](.dbp/templates/adoption-audit.md)).
5. **Bounded baseline adjustments**: Optional baseline hygiene fixes (`AGENTS.md`, `.gitignore`, `.env.example`, missing baseline configs) require explicit human approval. Defer substantive code refactors and feature gaps to **DWP** plans.
---

## Change and Git

- Significant changes use `CHG-*` under [`changes/`](changes/).
- Git history answers *what* changed; Change artifacts answer *why*.
- After approved changes, revalidate.
- Preserve superseded decisions.

---

## Autonomy levels (summary)

| Level | Role |
|-------|------|
| 0 Observe | Read, analyze, ask |
| 1 Document | Non-semantic hygiene and derived docs |
| 2 Propose | Hypotheses, proposals, impact analysis |
| 3 Execute approved | Apply approved decisions and revalidate |

Full constitution: see `DEEP_BUSINESS_PLAN_SPEC.md` §25.

---

## Interaction style (future DBP agent)

Conversational, minimum questions, maximum reduction of high-value uncertainty—not a fixed multi-field form.
