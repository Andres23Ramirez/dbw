# Deep Business Work Template

Plantilla reutilizable para GitHub (**iniciativas nuevas** con *Use this template* o **repositorios existentes** con [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md)). Une tres metodologías complementarias:

1. **Deep Business Plan (DBP)** — descubrimiento y definición de negocio/producto  
2. **Deep Architecture Plan (DAP)** — stack, arquitectura, contratos y estándares *antes* de codear features  
3. **Deep Work Plan (DWP)** — planificación de ingeniería y ejecución de software (metodología oficial)  

```text
Idea
 ↓
DBP
 ↓
Definición de producto validada
 ↓
Aprobación humana
 ↓
DAP  (wizard de stack + fundación técnica)
 ↓
Aprobación humana
 ↓
DWP  (docs oficiales)
 ↓
Ingeniería / código
```

---

# Español

## Filosofía

Este repositorio no es “otra carpeta de docs”. Es un **sistema disciplinado** para pasar de una intención humana a software construible, sin mezclar decisiones de negocio con decisiones técnicas.

### Principio central

> **El agente es dueño del proceso. Los humanos son dueños de las decisiones.**

Un agente (o una persona siguiendo el proceso) puede descubrir, preguntar, analizar evidencia, detectar contradicciones, proponer requisitos y ejecutar lo ya aprobado.  
No puede inventar por sí solo decisiones irreversibles de clientes, mercado, propuesta de valor, modelo de negocio, pricing, MVP, pivotes o “listo para desarrollo”.

### Tres capas, un sistema

| Capa | Pregunta | Responsabilidad |
|------|----------|-----------------|
| **DBP** | ¿Por qué, para quién, qué y con qué alcance? | Negocio, producto, requisitos, decisiones |
| **DAP** | ¿Con qué stack, arquitectura, contratos y estándares construimos? | Fundación técnica (wizard + docs en `engineering/`) |
| **DWP** | ¿Cómo planificamos e implementamos tarea a tarea? | Ejecución con [DWP oficial](https://deepworkplan.com/) |

DBP entrega un **contrato de producto** aprobado.  
DAP entrega una **fundación técnica** aprobada (sin codear features).  
DWP **ejecuta** sobre ambos. Si falta una decisión de negocio → vuelve a DBP.

### Cómo tratamos el conocimiento

Distinguimos siempre:

- Hecho / conocido  
- Supuesto / hipótesis  
- Propuesta  
- Decisión aprobada  
- Desconocido  
- Rechazado / reemplazado  

Nunca se convierte en silencio un supuesto en hecho, ni una propuesta en decisión.

### Evidencia → decisión → requisito

```text
Evidencia → Insight → Supuesto → Decisión → Producto → Requisito → Implementación
```

Y al revés: todo `REQ-*` debe poder responder **¿por qué existe?**

### Tres capas en el repo

| Capa | Qué es | Ejemplos |
|------|--------|----------|
| **Framework** | Cómo se gestiona el proyecto | `DEEP_*_SPEC.md`, `.dbp/`, `.dap/`, `AGENTS.md` |
| **Estado del proyecto** | Qué se sabe hoy | `business/`, `product/`, `engineering/`, … |
| **Ingeniería (código)** | Implementación de features | tras DAP + DWP (`apps/`, `src/`, …) |

`dbp.yaml` es un **índice derivado**, no la fuente de verdad.

### Git y cambios

- Git responde: **¿qué cambió?**  
- Los artefactos `CHG-*` responden: **¿por qué cambió?**  

Obsidian puede usarse como interfaz; la fuente de verdad sigue siendo el repositorio en Git.

### Documentación bilingüe (ES + EN)

Los documentos de iteración humana (`business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, `engineering/` y plantillas) viven **en el mismo archivo** con:

1. Sección **Español** (primero) — para stakeholders de negocio  
2. Sección **English** (después) — canónica para agentes e ingeniería  

Reglas:

- Siempre documentar en español e inglés.  
- Los **agentes solo usan la sección English** (+ frontmatter/IDs) para ahorrar tokens.  
- Specs de framework (`AGENTS.md`, `DEEP_BUSINESS_PLAN_SPEC.md`, schemas) permanecen en inglés.  

Detalle: [`.dbp/templates/bilingual-convention.md`](.dbp/templates/bilingual-convention.md) y [`AGENTS.md`](AGENTS.md).

---

## Deep Architecture Plan (DAP)

Paso **intermedio** entre producto aprobado y ejecución DWP. Evita que los agentes inventen arquitectura, estilo de código, contratos cliente↔API o deploy al codear.

**El template no asume web.** El wizard empieza por el **tipo de iniciativa**.

### Qué resuelve

- Tipo de entrega (API, web, móvil, multiplataforma, desktop, CLI, librería, …)
- Forma del repo y stack (wizard tipo CLI, defaults **por perfil**)
- Arquitectura y límites
- Contrato cliente↔servidor (o N/A)
- Estándares de código y design system (o N/A)
- Baseline de despliegue / distribución
- ADRs técnicos

### Paso 1 del wizard — tipo de iniciativa

| Kind | Significado |
|------|-------------|
| `web_app` | App web (+ API habitual) |
| `api_only` | Solo API / backend |
| `mobile_app` | App móvil |
| `multiplatform` | p. ej. móvil + web + API compartida |
| `desktop_app` | Desktop |
| `cli_tool` | CLI |
| `library_sdk` | Librería / SDK |
| `other` | El agente propone; tú confirmas |

Default *mostrado*: `web_app` (cámbialo si vas a multiplataforma, API, etc.).

### Defaults de ejemplo (perfil `web_app`)

| Paso | Default |
|------|---------|
| Repo | monorepo |
| Backend | NestJS |
| Frontend | Next.js |
| DB | PostgreSQL (alt. MongoDB) |
| Estilos | Tailwind CSS |
| Deploy BE | Fly.io |
| Deploy FE | Vercel |

Otros perfiles cambian los pasos (p. ej. `multiplatform` añade Expo + EAS; `api_only` omite UI). El resto (monorepo tool, ORM, auth, testing, CI) se **recomienda** y se confirma. Ver [`.dap/defaults.yaml`](.dap/defaults.yaml) y [`.dap/workflows/stack-wizard.md`](.dap/workflows/stack-wizard.md).

### Docs

- Spec: [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md)
- Estado: [`engineering/`](engineering/)
- Gate a DWP: [`engineering/dap-readiness.md`](engineering/dap-readiness.md)

---

## Deep Work Plan (DWP)

DBP responde *qué* construir. **DWP** responde *cómo* ejecutarlo en ingeniería con agentes.

### Qué es DWP

[Deep Work Plan](https://deepworkplan.com/) es una metodología **externa y oficial** (MIT) para planificación y ejecución de trabajo de software de largo horizonte con agentes de código.

En la práctica, DWP:

- Convierte el **repositorio** en el entorno de control del agente (contexto, reglas, plan durable, validaciones).
- Organiza el trabajo en **plan → tareas atómicas → gates de validación → estado reanudable**.
- Separa roles: humanos definen intención y “done”; agentes ejecutan tarea a tarea.
- Tras el onboarding, suele dejar artefactos de ingeniería (`AGENTS.md` adaptado al stack, `docs/`, skills en `.agents/`, planes en `.dwp/`).

```text
Contrato DBP aprobado (REQ-*, decisiones, MVP…)
        ↓
   DAP ready_for_dwp (stack + engineering/*)
        ↓
   Instalar / usar DWP (flujo oficial)
        ↓
   Plan técnico + tareas + checks
        ↓
   Código, tests, despliegue
```

### Documentación oficial (fuente de verdad)

Los agentes y humanos deben **basarse en la documentación oficial de DWP**, no en una versión reinventada dentro de este repo:

| Recurso | URL |
|---------|-----|
| Sitio / overview | [deepworkplan.com](https://deepworkplan.com/) |
| Init (instalación) | [deepworkplan.com/init.md](https://deepworkplan.com/init.md) |
| Methodology | [deepworkplan.com/methodology](https://deepworkplan.com/methodology) |
| Spec | [deepworkplan.com/spec](https://deepworkplan.com/spec) |
| Kit | [deepworkplan.com/kit](https://deepworkplan.com/kit) |

### Reglas de este template respecto a DWP

1. **No inventar** metodología, skills, formatos de plan ni “mejoras” locales de DWP.
2. **No modificar ni reescribir** la documentación/metodología oficial de DWP en este repositorio.
3. Este repo solo define el **contrato DBP ↔ DWP** (`validation/readiness.md`, workflows de handoff / return-to-dbp) y la frontera [`.dwp/README.md`](.dwp/README.md).
4. Al instalar DWP, **fusionar** convenciones de ingeniería en `AGENTS.md` **sin reemplazar** las reglas DBP y **sin sustituir** el spec oficial de DWP.
5. Las tareas DWP deben referenciar `REQ-*`. Si falta una decisión de negocio → volver a DBP, no inventarla.

### Cuándo entra DWP

Solo después de DBP validado + aprobación humana + `READY_FOR_DEVELOPMENT` / handoff. Hasta entonces, `.dwp/` es solo la frontera (planes/drafts gitignore cuando existan).

---

## Primeros pasos (Getting Started)

### 1A. Iniciativa nueva (usar la plantilla)

Guía completa: [`USE_THIS_TEMPLATE.md`](USE_THIS_TEMPLATE.md) (versión del framework: [`TEMPLATE_VERSION`](TEMPLATE_VERSION)).

1. En GitHub: **Use this template** (o clona y renombra la iniciativa).  
2. Ejecuta `./scripts/init-project.sh "Nombre de la iniciativa"`.  
3. Empieza DBP.

En esta fase **no** hay stack técnico elegido ni agente DBP automatizado: el proceso se ejecuta con humanos + asistentes siguiendo las reglas. Licencia: [`LICENSE`](LICENSE) (MIT).

### 1B. Integrar en un repositorio ya existente (*brownfield*)

Guía completa y prompt para el agente: [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md).

1. Instala el framework sin sobrescribir tu `README.md`, `LICENSE`, código ni tu `AGENTS.md` actual:
   ```bash
   cd /ruta/a/tu-repo-existente
   curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- . "Nombre del proyecto"
   ```
   *(O desde un clon local de este template: `./scripts/adopt-repo.sh /ruta/a/tu-repo-existente "Nombre del proyecto"`).*
2. Abre tu agente de código y ejecuta [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md):
   - Elige perfil **`full`** (reconstruye DAP + inventario `REQ-*` y negocio) o **`fast`** (auditoría DAP profunda + DBP ligero para empezar a usar `REQ-*` en lo nuevo).
   - El agente audita el código y documenta en `validation/adoption-audit.md` **qué tiene bien**, **qué inconsistencias hay** y **qué falta**.
   - Tras tu aprobación, aplica ajustes base seguros (`AGENTS.md`, `.gitignore`, `.env.example`) y deja cambios mayores de código listos como primer plan de nivelación para **DWP**.

### 2. Leer las reglas base

1. [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md) — especificación normativa de DBP  
2. [`AGENTS.md`](AGENTS.md) — reglas para agentes/humanos en el repo  
3. [`.dbp/workflows/start-dbp.md`](.dbp/workflows/start-dbp.md) — arranque del ciclo  

### 3. Arrancar DBP

1. Escribe la intención a alto nivel en [`business/overview.md`](business/overview.md) (usa `_TBD_` si aún no sabes).  
2. Confirma que [`dbp.yaml`](dbp.yaml) está en `status: initiated`.  
3. Pasa a **descubrimiento**: evidencia en `knowledge/evidence/`, supuestos en `business/assumptions/`, preguntas en `validation/open-questions.md`.  
4. Completa en orden conceptual:
   - Problema → [`business/problem.md`](business/problem.md)  
   - Clientes / mercado / modelo → `business/`  
   - Visión, MVP, alcance → `product/`  
   - Requisitos → `requirements/` (`REQ-001`, …) usando [`.dbp/templates/`](.dbp/templates/)  

### 4. Validar y aprobar

1. Revisa contradicciones, riesgos y preguntas abiertas en [`validation/`](validation/).  
2. No declares listo si hay contradicciones **críticas** o decisiones bloqueantes sin respuesta.  
3. Obtén **aprobación humana**.  
4. Completa el contrato en [`validation/readiness.md`](validation/readiness.md).  

### 5. Entregar a DAP (fundación técnica)

1. Con DBP en `ready_for_development`, arranca [`.dap/workflows/start-dap.md`](.dap/workflows/start-dap.md).  
2. Recorre el wizard ([stack-wizard](.dap/workflows/stack-wizard.md)): **primero** `initiative_kind`, luego defaults del perfil.  
3. Completa arquitectura, contrato cliente↔API (o N/A), estándares, design system (o N/A), deploy.  
4. Aprueba [`engineering/dap-readiness.md`](engineering/dap-readiness.md).  

### 6. Entregar a DWP (ejecución)

1. Sigue [`.dap/workflows/handoff-to-dwp.md`](.dap/workflows/handoff-to-dwp.md).  
2. Instala DWP con el flujo oficial ([init.md](https://deepworkplan.com/init.md)).  
3. **No** reescribas la metodología DWP. Primer plan recomendado: scaffold, luego features `REQ-*`.  
4. Si falta una decisión de negocio: return-to-dbp.  

### Flujo mínimo

```text
DBP: … → READY_FOR_DEVELOPMENT
DAP: wizard → READY_FOR_DWP
DWP: scaffold → features → …
```

### Estructura rápida

```text
business/       → negocio (SoT)
product/        → producto, sin tecnología
knowledge/      → evidencia e insights
decisions/      → realidad aprobada (DEC-*)
changes/        → por qué cambió (CHG-*)
requirements/   → REQ-*
validation/     → crítica + handoff DBP
engineering/    → fundación DAP (stack, arquitectura, …)
.dbp/           → framework DBP
.dap/           → framework DAP + defaults wizard
.dwp/           → frontera DWP (planes gitignore)
```

### Enlaces útiles

| Recurso | Ruta / URL |
|---------|------------|
| Usar plantilla (nuevo repo) | [`USE_THIS_TEMPLATE.md`](USE_THIS_TEMPLATE.md) |
| Adoptar en repo existente | [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) |
| Versión template | [`TEMPLATE_VERSION`](TEMPLATE_VERSION) |
| Spec DBP | [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md) |
| Spec DAP | [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md) |
| DAP defaults | [`.dap/defaults.yaml`](.dap/defaults.yaml) |
| DAP wizard | [`.dap/workflows/stack-wizard.md`](.dap/workflows/stack-wizard.md) |
| Ingeniería | [`engineering/`](engineering/) |
| Handoff DBP | [`validation/readiness.md`](validation/readiness.md) |
| Handoff DAP | [`engineering/dap-readiness.md`](engineering/dap-readiness.md) |
| DWP oficial | [deepworkplan.com](https://deepworkplan.com/) |
| DWP init | [deepworkplan.com/init.md](https://deepworkplan.com/init.md) |

---

# English

## Philosophy

This repository is not “just another docs folder”. It is a **disciplined system** for moving from human intent to buildable software—without mixing business decisions with technical ones.

### Core principle

> **The agent owns the process. Humans own the decisions.**

An agent (or a person following the process) may discover, ask, analyze evidence, detect contradictions, propose requirements, and execute what was already approved.  
It must not invent irreversible decisions about customers, market, value proposition, business model, pricing, MVP, pivots, or readiness for development.

### Three layers, one system

| Layer | Question | Owns |
|-------|----------|------|
| **DBP** | Why, for whom, what, and with what scope? | Business, product, requirements, decisions |
| **DAP** | With what stack, architecture, contracts, and standards? | Technical foundation (`engineering/` + wizard) |
| **DWP** | How do we plan and implement task by task? | Execution via [official DWP](https://deepworkplan.com/) |

DBP delivers an approved **product contract**.  
DAP delivers an approved **technical foundation** (no feature coding).  
DWP **executes** on top of both. Missing business decision → return to DBP.

### How we treat knowledge

We always distinguish:

- Known / fact  
- Assumption / hypothesis  
- Proposed  
- Decided  
- Unknown  
- Rejected / superseded  

Never silently turn an assumption into a fact, or a proposal into a decision.

### Evidence → decision → requirement

```text
Evidence → Insight → Assumption → Decision → Product → Requirement → Implementation
```

And in reverse: every `REQ-*` should answer **why does this exist?**

### Three layers in the repo

| Layer | Meaning | Examples |
|-------|---------|----------|
| **Framework** | How the project is managed | `DEEP_*_SPEC.md`, `.dbp/`, `.dap/`, `AGENTS.md` |
| **Project state** | What is known today | `business/`, `product/`, `engineering/`, … |
| **Engineering (code)** | Feature implementation | after DAP + DWP (`apps/`, `src/`, …) |

`dbp.yaml` is a **derived index**, not the source of truth.

### Git and changes

- Git answers: **what changed?**  
- `CHG-*` artifacts answer: **why did it change?**  

Obsidian may be used as an interface; Git remains the source of truth.

### Bilingual documentation (ES + EN)

Human-iteration documents (`business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, `engineering/`, and templates) live in the **same file** with:

1. **Español** section (first) — for business stakeholders  
2. **English** section (second) — canonical for agents and engineering  

Rules:

- Always document in Spanish and English.  
- **Agents use only the English section** (+ frontmatter/IDs) to save tokens.  
- Framework specs (`AGENTS.md`, `DEEP_BUSINESS_PLAN_SPEC.md`, schemas) remain English-only.  

Details: [`.dbp/templates/bilingual-convention.md`](.dbp/templates/bilingual-convention.md) and [`AGENTS.md`](AGENTS.md).

---

## Deep Architecture Plan (DAP)

**Intermediate** step between approved product and DWP execution. Stops agents from inventing architecture, coding style, client↔API contracts, or deploy while coding features.

**This template does not assume web.** The wizard starts with **initiative kind**.

### What it covers

- Delivery shape (API, web, mobile, multiplatform, desktop, CLI, library, …)
- Repo shape and stack (CLI-like wizard, defaults **per profile**)
- Architecture and boundaries
- Client↔server contract (or N/A)
- Coding standards and design system (or N/A)
- Deploy / distribution baseline
- Technical ADRs

### Wizard step 1 — initiative kind

| Kind | Meaning |
|------|---------|
| `web_app` | Web app (+ usual API) |
| `api_only` | API / backend only |
| `mobile_app` | Mobile app |
| `multiplatform` | e.g. mobile + web + shared API |
| `desktop_app` | Desktop |
| `cli_tool` | CLI |
| `library_sdk` | Library / SDK |
| `other` | Agent proposes; you confirm |

*Shown* default: `web_app` (change it for multiplatform, API-only, etc.).

### Example defaults (profile `web_app`)

| Step | Default |
|------|---------|
| Repo | monorepo |
| Backend | NestJS |
| Frontend | Next.js |
| DB | PostgreSQL (alt: MongoDB) |
| Styling | Tailwind CSS |
| BE deploy | Fly.io |
| FE deploy | Vercel |

Other profiles change the steps (e.g. `multiplatform` adds Expo + EAS; `api_only` skips UI). Everything else (monorepo tool, ORM, auth, testing, CI) is **recommended** then confirmed. See [`.dap/defaults.yaml`](.dap/defaults.yaml) and [`.dap/workflows/stack-wizard.md`](.dap/workflows/stack-wizard.md).

### Docs

- Spec: [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md)
- State: [`engineering/`](engineering/)
- Gate to DWP: [`engineering/dap-readiness.md`](engineering/dap-readiness.md)

---

## Deep Work Plan (DWP)

DBP answers *what* to build. **DWP** answers *how* to execute it in engineering with agents.

### What DWP is

[Deep Work Plan](https://deepworkplan.com/) is an **external, official** (MIT) methodology for planning and executing long-horizon software work with coding agents.

In practice, DWP:

- Turns the **repository** into the agent harness (context, guardrails, durable plan, validation).
- Organizes work as **plan → atomic tasks → validation gates → resumable state**.
- Separates roles: humans set intent and “done”; agents execute task by task.
- After onboarding, typically adds engineering artifacts (stack-adapted `AGENTS.md`, `docs/`, skills under `.agents/`, plans under `.dwp/`).

```text
Approved DBP contract (REQ-*, decisions, MVP…)
        ↓
   DAP ready_for_dwp (stack + engineering/*)
        ↓
   Install / use DWP (official flow)
        ↓
   Technical plan + tasks + checks
        ↓
   Code, tests, deployment
```

### Official documentation (source of truth)

Agents and humans must **follow the official DWP documentation**, not a reinvented local copy in this repo:

| Resource | URL |
|----------|-----|
| Site / overview | [deepworkplan.com](https://deepworkplan.com/) |
| Init (install) | [deepworkplan.com/init.md](https://deepworkplan.com/init.md) |
| Methodology | [deepworkplan.com/methodology](https://deepworkplan.com/methodology) |
| Spec | [deepworkplan.com/spec](https://deepworkplan.com/spec) |
| Kit | [deepworkplan.com/kit](https://deepworkplan.com/kit) |

### Rules in this template regarding DWP

1. **Do not invent** DWP methodology, skills, plan formats, or local “improvements” to DWP.
2. **Do not modify or rewrite** official DWP documentation/methodology inside this repository.
3. This repo only defines the **DBP ↔ DWP contract** (`validation/readiness.md`, handoff / return-to-dbp workflows) and the boundary [`.dwp/README.md`](.dwp/README.md).
4. When installing DWP, **merge** engineering conventions into `AGENTS.md` **without replacing** DBP rules and **without substituting** the official DWP spec.
5. DWP tasks must reference `REQ-*`. If a business decision is missing → return to DBP; do not invent it.

### When DWP starts

Only after validated DBP + human approval + `READY_FOR_DEVELOPMENT` / handoff. Until then, `.dwp/` is only the boundary (gitignored plans/drafts when they exist).

---

## Getting Started

### 1A. New initiative (use the template)

Full guide: [`USE_THIS_TEMPLATE.md`](USE_THIS_TEMPLATE.md) (framework version: [`TEMPLATE_VERSION`](TEMPLATE_VERSION)).

1. On GitHub: **Use this template** (or clone and rename the initiative).  
2. Run `./scripts/init-project.sh "Initiative Name"`.  
3. Start DBP.

This phase has **no** chosen tech stack and **no** automated DBP agent—you run the process with humans + assistants following the rules. License: [`LICENSE`](LICENSE) (MIT).

### 1B. Integrate into an existing repository (*brownfield*)

Full guide and copy-paste agent prompt: [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md).

1. Install the framework non-destructively (never overwrites `README.md`, `LICENSE`, source code, or existing `AGENTS.md`):
   ```bash
   cd /path/to/your-existing-repo
   curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- . "Project Name"
   ```
   *(Or from a local clone of this template: `./scripts/adopt-repo.sh /path/to/your-existing-repo "Project Name"`).*
2. Open your coding agent and run [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md):
   - Pick **`full`** (reconstructs DAP + `REQ-*` inventory + business gaps) or **`fast`** (deep DAP audit + lightweight DBP baseline so new work uses `REQ-*` immediately).
   - The agent audits your codebase and fills `validation/adoption-audit.md` (**what works well**, **drift/inconsistencies**, and **missing gaps**).
   - With your approval, it applies bounded baseline hygiene (`AGENTS.md`, `.gitignore`, `.env.example`) and hands larger code leveling work to **DWP**.

### 2. Read the base rules

1. [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md) — normative DBP specification  
2. [`AGENTS.md`](AGENTS.md) — repository rules for agents/humans  
3. [`.dbp/workflows/start-dbp.md`](.dbp/workflows/start-dbp.md) — start the lifecycle  

### 3. Start DBP

1. Capture high-level intent in [`business/overview.md`](business/overview.md) (use `_TBD_` when unknown).  
2. Confirm [`dbp.yaml`](dbp.yaml) shows `status: initiated`.  
3. Move into **discovery**: evidence under `knowledge/evidence/`, assumptions under `business/assumptions/`, questions under `validation/open-questions.md`.  
4. Fill in conceptual order:
   - Problem → [`business/problem.md`](business/problem.md)  
   - Customers / market / model → `business/`  
   - Vision, MVP, scope → `product/`  
   - Requirements → `requirements/` (`REQ-001`, …) using [`.dbp/templates/`](.dbp/templates/)  

### 4. Validate and approve

1. Review contradictions, risks, and open questions under [`validation/`](validation/).  
2. Do not declare ready with **critical** contradictions or unanswered blocking decisions.  
3. Obtain **human approval**.  
4. Complete the contract in [`validation/readiness.md`](validation/readiness.md).  

### 5. Hand off to DAP (technical foundation)

1. With DBP at `ready_for_development`, start [`.dap/workflows/start-dap.md`](.dap/workflows/start-dap.md).  
2. Walk the wizard ([stack-wizard](.dap/workflows/stack-wizard.md)): **`initiative_kind` first**, then profile defaults.  
3. Complete architecture, client↔API contract (or N/A), standards, design system (or N/A), deploy.  
4. Approve [`engineering/dap-readiness.md`](engineering/dap-readiness.md).  

### 6. Hand off to DWP (execution)

1. Follow [`.dap/workflows/handoff-to-dwp.md`](.dap/workflows/handoff-to-dwp.md).  
2. Install DWP via the official flow ([init.md](https://deepworkplan.com/init.md)).  
3. **Do not** rewrite DWP methodology. Recommended first plan: scaffold, then `REQ-*` features.  
4. Missing business decision → return-to-dbp.  

### Minimal flow

```text
DBP: … → READY_FOR_DEVELOPMENT
DAP: wizard → READY_FOR_DWP
DWP: scaffold → features → …
```

### Quick structure

```text
business/       → business SoT
product/        → product, technology-agnostic
knowledge/      → evidence and insights
decisions/      → approved reality (DEC-*)
changes/        → why it changed (CHG-*)
requirements/   → REQ-*
validation/     → criticism + DBP handoff
engineering/    → DAP foundation (stack, architecture, …)
.dbp/           → DBP framework
.dap/           → DAP framework + wizard defaults
.dwp/           → DWP boundary (gitignored plans)
```

### Useful links

| Resource | Path / URL |
|----------|------------|
| Use this template (new repo) | [`USE_THIS_TEMPLATE.md`](USE_THIS_TEMPLATE.md) |
| Adopt in existing repo | [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) |
| Template version | [`TEMPLATE_VERSION`](TEMPLATE_VERSION) |
| DBP spec | [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md) |
| DAP spec | [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md) |
| DAP defaults | [`.dap/defaults.yaml`](.dap/defaults.yaml) |
| DAP wizard | [`.dap/workflows/stack-wizard.md`](.dap/workflows/stack-wizard.md) |
| Engineering | [`engineering/`](engineering/) |
| DBP handoff | [`validation/readiness.md`](validation/readiness.md) |
| DAP handoff | [`engineering/dap-readiness.md`](engineering/dap-readiness.md) |
| Official DWP | [deepworkplan.com](https://deepworkplan.com/) |
| DWP init | [deepworkplan.com/init.md](https://deepworkplan.com/init.md) |
