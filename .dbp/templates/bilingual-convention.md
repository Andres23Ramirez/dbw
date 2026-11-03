# Bilingual document convention / Convención bilingüe

> Framework note (English). Applies to all human-iteration Markdown under `business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, `engineering/`, and artifact templates.

## Required layout

```markdown
---
id: ...
type: ...
# optional hint for agents:
# agent_locale: en
---

# ID — Title

> ES+EN | Agents: use the **English** section only.

## Español

...contenido para stakeholders de negocio...

## English

...canonical content for agents and engineering handoff...
```

## Rules

1. **Always** maintain Spanish + English in the same file for human-iteration docs.
2. **Agents** read/write **English only** (and YAML frontmatter), unless the human asks to sync Spanish.
3. When English changes, Spanish should be updated in the same change when a human is iterating; agents may flag `spanish_sync: pending` in frontmatter instead of auto-translating every time.
4. IDs, status enums, and link targets stay language-neutral (`REQ-001`, `approved`, paths).

See also: [`AGENTS.md`](../../AGENTS.md), [`DEEP_BUSINESS_PLAN_SPEC.md`](../../DEEP_BUSINESS_PLAN_SPEC.md) §27.
