---
type: handoff-contract
dbp_version: "0.1"
status: not_ready
created_at: 2026-09-11
updated_at: 2026-09-11
approved_decisions: []
requirements: []
known_assumptions: []
known_risks: []
blockers: 0
agent_locale: en
---

# Readiness for Development / Listo para desarrollo

> ES+EN | Agents: use the **English** section only.

## Español

Contrato principal de **handoff DBP → DWP**.

### Estado

`not_ready`

Valores permitidos: `not_ready` | `ready_for_development` | `handed_off`

### Resumen de gates

| Chequeo | Resultado |
|---------|-----------|
| Contradicciones críticas | _Aún no revisado_ |
| Preguntas abiertas bloqueantes | _Aún no revisado_ |
| Decisiones materiales aprobadas | _No_ |
| Requisitos MVP aprobados | _No_ |
| Aprobación humana de readiness | _Pendiente_ |

### Paquete de handoff (lo que recibe DWP)

Cuando el estado sea `ready_for_development`, este contrato debe identificar:

#### Negocio

- Problema → [`business/problem.md`](../business/problem.md)
- Clientes → [`business/customers.md`](../business/customers.md)
- Propuesta de valor / modelo → [`business/business-model.md`](../business/business-model.md)

#### Producto

- Visión → [`product/vision.md`](../product/vision.md)
- Personas → [`product/personas/`](../product/personas/)
- Journeys → [`product/journeys/`](../product/journeys/)
- Capacidades → [`product/capabilities/`](../product/capabilities/)
- Features → [`product/features/`](../product/features/)
- MVP → [`product/mvp.md`](../product/mvp.md)
- Fuera de alcance → [`product/out-of-scope.md`](../product/out-of-scope.md)

#### Requisitos y reglas

- Requisitos → [`requirements/`](../requirements/)
- Reglas de negocio, criterios de aceptación, NFRs (en cada `REQ-*`)
- Restricciones y supuestos vigentes
- Riesgos → [`validation/risks.md`](risks.md)
- Decisiones aprobadas → [`decisions/`](../decisions/)

#### IDs indexados

```yaml
approved_decisions: []    # ej. DEC-001
requirements: []          # ej. REQ-001
known_assumptions: []     # ej. ASM-001
known_risks: []           # ej. RSK-001
```

#### Trazabilidad esperada para DWP

```text
Tarea DWP → REQ-* → FTR-* → CAP-* → DEC-* → ASM-* → EVD-*
```

### Vinculación de versión DWP

DWP debe registrar qué `dbp_version` implementa. Cambiar requisitos después del handoff requiere `CHG-*`, análisis de impacto (incl. `dwp_dependencies`) y revalidación.

### Workflows relacionados

- [`.dbp/workflows/ready-for-development.md`](../.dbp/workflows/ready-for-development.md)
- [`.dbp/workflows/handoff-to-dwp.md`](../.dbp/workflows/handoff-to-dwp.md)
- [`.dbp/workflows/return-to-dbp.md`](../.dbp/workflows/return-to-dbp.md)

## English

Primary **DBP → DWP handoff contract**.

### Status

`not_ready`

Allowed values: `not_ready` | `ready_for_development` | `handed_off`

### Gate Summary

| Check | Result |
|-------|--------|
| Critical contradictions | _None checked yet_ |
| Blocking open questions | _None checked yet_ |
| Material decisions approved | _No_ |
| Requirements approved for MVP | _No_ |
| Human approval for readiness | _Pending_ |

### Handoff Package (what DWP receives)

When status becomes `ready_for_development`, this contract must identify:

#### Business

- Problem → [`business/problem.md`](../business/problem.md)
- Customers → [`business/customers.md`](../business/customers.md)
- Value proposition / business model → [`business/business-model.md`](../business/business-model.md)

#### Product

- Vision → [`product/vision.md`](../product/vision.md)
- Personas → [`product/personas/`](../product/personas/)
- Journeys → [`product/journeys/`](../product/journeys/)
- Capabilities → [`product/capabilities/`](../product/capabilities/)
- Features → [`product/features/`](../product/features/)
- MVP → [`product/mvp.md`](../product/mvp.md)
- Out of scope → [`product/out-of-scope.md`](../product/out-of-scope.md)

#### Requirements and rules

- Requirements → [`requirements/`](../requirements/)
- Business rules, acceptance criteria, NFRs (inside each `REQ-*`)
- Constraints and assumptions in force
- Risks → [`validation/risks.md`](risks.md)
- Approved decisions → [`decisions/`](../decisions/)

#### Indexed IDs

Mirror these lists in the YAML frontmatter when populating the contract:

```yaml
approved_decisions: []    # e.g. DEC-001
requirements: []          # e.g. REQ-001
known_assumptions: []     # e.g. ASM-001
known_risks: []           # e.g. RSK-001
```

#### Traceability expectation for DWP

```text
DWP Task → REQ-* → FTR-* → CAP-* → DEC-* → ASM-* → EVD-*
```

### DWP version binding

DWP must record which `dbp_version` it is implementing. Changing requirements after handoff requires a `CHG-*`, impact analysis (including `dwp_dependencies`), and revalidation—never a silent edit that invalidates engineering work.

### Related workflows

- [`.dbp/workflows/ready-for-development.md`](../.dbp/workflows/ready-for-development.md)
- [`.dbp/workflows/handoff-to-dwp.md`](../.dbp/workflows/handoff-to-dwp.md)
- [`.dbp/workflows/return-to-dbp.md`](../.dbp/workflows/return-to-dbp.md)
