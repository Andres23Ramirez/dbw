---
type: adoption-audit
status: draft
adoption_profile: full
initiative_kind_detected: null
created_at: 2026-11-30
updated_at: 2026-11-30
related_evidence: []
blockers: 0
agent_locale: en
---

# Existing-Repository Adoption Audit / Auditoría de adopción de repositorio existente

> ES+EN | Agents: use the **English** section only.

## Español

Diagnóstico inicial al integrar **Deep Business Work (DBP → DAP → DWP)** en un repositorio con código existente.

### 1. Resumen ejecutivo

- **Perfil de adopción elegido:** _TBD_ (`full` | `fast`)
- **`initiative_kind` detectado:** _TBD_
- **Estado general del repo:** _TBD_
- **Evidencia base registrada (`EVD-*`):** _TBD_

### 2. Qué tiene bien (Mantener como baseline oficial)

Patrones sanos, arquitectura clara, contratos, tests, CI/CD o flujos ya implementados que deben preservarse y documentarse como estándar en `engineering/` y `product/`.

| Área | Hallazgo positivo | Destino en DBW |
|------|-------------------|----------------|
| Stack / Repo | _TBD_ | `engineering/stack.md` |
| Arquitectura | _TBD_ | `engineering/architecture.md` |
| Contratos / API | _TBD_ | `engineering/fe-be-contract.md` |
| Calidad / Tests / CI | _TBD_ | `engineering/coding-standards.md` |
| Producto implementado | _TBD_ | `product/` · `requirements/` |

### 3. Inconsistencias, deriva o deuda detectada (Drift)

Contradicciones entre código y documentación previa, múltiples formas de resolver lo mismo, acoplamientos riesgosos o reglas de negocio ambiguas en código.

| Severidad | Área | Descripción | Acción recomendada |
|-----------|------|-------------|--------------------|
| `warning` | _TBD_ | _TBD_ | _Aceptar / Ajustar base / Diferir a DWP_ |

### 4. Qué falta para operar bajo DBW (Gaps)

#### 4.1 Brechas técnicas (DAP — `engineering/`)

- [ ] `initiative_kind` y stack real confirmados
- [ ] Límites de arquitectura documentados
- [ ] Contrato cliente↔servidor documentado (o marcado N/A)
- [ ] Estándares de código y linters/tests claros
- [ ] Design system documentado (o marcado N/A)
- [ ] Baseline de despliegue / variables de entorno (`.env.example`)

#### 4.2 Brechas de negocio y producto (DBP — `business/`, `product/`, `requirements/`)

- [ ] Problema, cliente objetivo y propuesta de valor confirmados por humanos
- [ ] Alcance actual vs fuera de alcance explícitos
- [ ] Requisitos `REQ-*` base (perfil `full`) o resumen base para nuevos `REQ-*` (perfil `fast`)
- [ ] Preguntas abiertas críticas respondidas en [`validation/open-questions.md`](open-questions.md)

### 5. Plan de ajuste y nivelación (requiere aprobación humana)

#### A. Ajustes base inmediatos durante la adopción (higiene no invasiva)

Solo ejecutar tras confirmación explícita del humano:

- [ ] Fusionar reglas de `AGENTS.md` existente (respaldado en `.dbp/imported/`) con reglas DBP/DAP y convenciones reales del stack
- [ ] Asegurar entradas de `.gitignore` (`.dwp/plans/`, `.dwp/drafts/`, `tmp/`, `.env`)
- [ ] Crear/actualizar archivos base faltantes aprobados (ej. `.env.example`, configs mínimas)

#### B. Backlog de nivelación diferido a DWP (cambios de código o refactors)

Tareas técnicas o de producto que **no** se tocan durante la auditoría y pasan al primer plan de **Deep Work Plan (DWP)**:

1. _TBD_

### 6. Aprobación humana del diagnóstico

- **Estado:** `draft` (`draft` | `under_review` | `baseline_approved` | `superseded`)
- **Aprobado por:** _Pendiente_
- **Notas / decisiones tomadas:** _TBD_

---

## English

Initial diagnosis when integrating **Deep Business Work (DBP → DAP → DWP)** into an existing codebase.

### 1. Executive summary

- **Chosen adoption profile:** _TBD_ (`full` | `fast`)
- **Detected `initiative_kind`:** _TBD_
- **Overall repository health:** _TBD_
- **Recorded codebase evidence (`EVD-*`):** _TBD_

### 2. What works well (Keep as official baseline)

Healthy conventions, clear module boundaries, contracts, automated tests, CI/CD, or working product flows that should be preserved and codified in `engineering/` and `product/`.

| Area | Strength / healthy pattern | Target DBW artifact |
|------|----------------------------|---------------------|
| Stack / Repo | _TBD_ | `engineering/stack.md` |
| Architecture | _TBD_ | `engineering/architecture.md` |
| Contracts / API | _TBD_ | `engineering/fe-be-contract.md` |
| Quality / Tests / CI | _TBD_ | `engineering/coding-standards.md` |
| Implemented product | _TBD_ | `product/` · `requirements/` |

### 3. Inconsistencies, drift, or technical/product debt

Contradictions between code and prior docs, competing patterns across modules, risky coupling, or ambiguous/hardcoded business rules.

| Severity | Area | Finding | Recommended disposition |
|----------|------|---------|-------------------------|
| `warning` | _TBD_ | _TBD_ | _Accept as-is / Immediate hygiene / Defer to DWP_ |

### 4. What is missing to operate under DBW (Gaps)

#### 4.1 Technical foundation gaps (DAP — `engineering/`)

- [ ] `initiative_kind` and actual stack human-confirmed
- [ ] Architecture boundaries documented
- [ ] Client↔server contract documented (or marked N/A)
- [ ] Coding standards and lint/test commands documented
- [ ] Design system documented (or marked N/A)
- [ ] Deployment baseline and environment template (`.env.example`)

#### 4.2 Business & product gaps (DBP — `business/`, `product/`, `requirements/`)

- [ ] Problem, target customer, and value proposition human-confirmed
- [ ] Current in-scope vs out-of-scope explicitly stated
- [ ] Baseline `REQ-*` inventory (`full` profile) or lightweight baseline for new `REQ-*` (`fast` profile)
- [ ] Blocking open questions resolved in [`validation/open-questions.md`](open-questions.md)

### 5. Repo adjustment & leveling plan (requires human approval)

#### A. Immediate baseline hygiene adjustments (non-invasive, during adoption)

Execute **only** after explicit human confirmation:

- [ ] Merge prior `AGENTS.md` rules (backed up under `.dbp/imported/`) with DBW rules and actual codebase conventions
- [ ] Ensure `.gitignore` entries (`.dwp/plans/`, `.dwp/drafts/`, `tmp/`, `.env`)
- [ ] Create/update human-approved baseline files (e.g. `.env.example`, missing config stubs)

#### B. Leveling backlog deferred to DWP (code changes, tests, refactors)

Substantive code or test work that is **not** modified during audit and becomes the recommended first **Deep Work Plan (DWP)** plan:

1. _TBD_

### 6. Human approval of audit baseline

- **Status:** `draft` (`draft` | `under_review` | `baseline_approved` | `superseded`)
- **Approved by:** _Pending_
- **Notes / decisions:** _TBD_
