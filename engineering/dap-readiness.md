---
type: dap-handoff-contract
dap_version: "0.2"
dbp_version: "0.2"
status: not_ready
created_at: 2026-09-12
updated_at: 2026-09-12
stack_confirmed: false
agent_locale: en
---

# DAP Readiness / Listo para DWP

> ES+EN | Agents: use the **English** section only.

## Español

Contrato **DAP → DWP**. No empezar features hasta `ready_for_dwp` + aprobación humana.

### Estado

`not_ready`

Valores: `not_ready` | `ready_for_dwp` | `handed_off_to_dwp`

### Gates

| Chequeo | Resultado |
|---------|-----------|
| `initiative_kind` elegido | _No_ |
| Stack confirmado | _No_ |
| Arquitectura documentada | _No_ |
| Contrato cliente↔servidor o N/A | _No_ |
| Estándares de código | _No_ |
| Design system o N/A | _No_ |
| Deploy baseline | _No_ |
| Preguntas críticas abiertas | _—_ |
| Aprobación humana | _Pendiente_ |

### Stack (resumen)

_TBD_ — ver [stack.md](stack.md)

### Docs de fundación

- [overview.md](overview.md)
- [stack.md](stack.md)
- [architecture.md](architecture.md)
- [fe-be-contract.md](fe-be-contract.md)
- [coding-standards.md](coding-standards.md)
- [design-system.md](design-system.md)
- [deployment.md](deployment.md)
- [adrs/](adrs/)

### DBP

- Versión / readiness: [`validation/readiness.md`](../validation/readiness.md)

### DWP

Usar documentación **oficial** únicamente: [deepworkplan.com](https://deepworkplan.com/), [init.md](https://deepworkplan.com/init.md). No reescribir DWP aquí.

Primer plan DWP recomendado: scaffold según stack, luego features `REQ-*`.

## English

**DAP → DWP** contract. Do not start feature coding until `ready_for_dwp` + human approval.

### Status

`not_ready`

Values: `not_ready` | `ready_for_dwp` | `handed_off_to_dwp`

### Gates

| Check | Result |
|-------|--------|
| `initiative_kind` chosen | _No_ |
| Stack confirmed | _No_ |
| Architecture documented | _No_ |
| Client↔server contract or N/A | _No_ |
| Coding standards | _No_ |
| Design system or N/A | _No_ |
| Deploy baseline | _No_ |
| Critical open questions | _—_ |
| Human approval | _Pending_ |

### Stack (summary)

_TBD_ — see [stack.md](stack.md)

### Foundation docs

- [overview.md](overview.md)
- [stack.md](stack.md)
- [architecture.md](architecture.md)
- [fe-be-contract.md](fe-be-contract.md)
- [coding-standards.md](coding-standards.md)
- [design-system.md](design-system.md)
- [deployment.md](deployment.md)
- [adrs/](adrs/)

### DBP

- Version / readiness: [`validation/readiness.md`](../validation/readiness.md)

### DWP

Use **official** documentation only: [deepworkplan.com](https://deepworkplan.com/), [init.md](https://deepworkplan.com/init.md). Do not rewrite DWP here.

Recommended first DWP plan: scaffold per stack, then feature `REQ-*` work.
