# Adopt in an existing repository / Integrar en un repositorio existente

> ES+EN | Agents: use the **English** section only.

## Español

### Objetivo

Integrar **Deep Business Work (DBP → DAP → DWP)** en un **repositorio que ya tiene código** (*brownfield*), analizar cómo está construido hoy, identificar qué tiene bien y qué le falta, y ajustarlo sin destruir archivos existentes (`README.md`, `LICENSE`, código fuente ni un `AGENTS.md` previo).

### Paso 1 — Instalar el framework de forma no destructiva

#### Opción A — One-liner desde GitHub (parado dentro de tu repo existente)

```bash
cd /ruta/a/tu-repo-existente

# Opcional: previsualizar sin tocar ningún archivo (--dry-run)
curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- --dry-run . "Nombre de tu proyecto"

# Instalar
curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- . "Nombre de tu proyecto"
```

*(Si tu copia del template vive en otro repositorio o rama, define `DBW_REPO=owner/repo DBW_REF=main`).*

#### Opción B — Desde un clon local del template

```bash
./scripts/adopt-repo.sh /ruta/a/tu-repo-existente "Nombre de tu proyecto"
```

#### Garantías del instalador (`scripts/adopt-repo.sh`)

- **No sobrescribe** tu `README.md`, `LICENSE`, código fuente, tests ni workflows existentes.
- Copia las especificaciones (`DEEP_*_SPEC.md`), `.dbp/`, `.dap/`, `.dwp/` y solo crea archivos faltantes en `business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/` y `engineering/`.
- **Si ya tenías `AGENTS.md`:** guarda un respaldo intacto en `.dbp/imported/AGENTS.pre-dbw.md`, copia la referencia completa en `.dbp/AGENTS.dbw.md` y agrega un bloque puente al final de tu `AGENTS.md` sin borrar tus reglas actuales.
- **`.gitignore`:** solo añade `.dwp/plans/`, `.dwp/drafts/` y `tmp/` si aún no estaban.
- Inicializa `dbp.yaml`, `engineering/dap.yaml` en `mode: brownfield` y crea `validation/adoption-audit.md`.

### Paso 2 — Ejecutar la auditoría y nivelación con tu agente

Abre tu agente (Antigravity, Cursor, Claude Code, Codex, etc.) en el repositorio destino y pégale este prompt:

```text
Lee AGENTS.md, ADOPT_EXISTING_REPO.md y .dbp/workflows/adopt-existing-repo.md.
Vamos a adoptar DBW en este repositorio existente paso a paso:
1. Pregúntame primero qué perfil de adopción quiero (full o fast).
2. Analiza el código, configuración, tests, CI/CD y documentación existente (como evidencia EVD-*).
3. Completa validation/adoption-audit.md separando qué tiene bien el repo, qué inconsistencias ves y qué falta en DAP y DBP.
4. Hazme solo las preguntas clave que el código no responde y reconstruye engineering/* y los artefactos DBP correspondientes.
5. Proponme los ajustes base no invasivos (AGENTS.md unificado, .gitignore, .env.example, configs base) para mi aprobación explícita, y deja los cambios de código mayores listos como plan de nivelación para DWP.
```

### Qué esperar de los dos perfiles de adopción

| Perfil | Cuándo usarlo | Qué reconstruye |
|--------|---------------|-----------------|
| `full` *(Recomendado)* | Quieres trazabilidad completa sobre todo el producto actual y futuro | Fundación técnica DAP completa + inventario `CAP-*` / `FTR-*` / `REQ-*` desde el código (`EVD-*`) + entrevista de negocio |
| `fast` | Proyecto maduro donde quieres gobernanza inmediata sin documentar cada feature histórico | Fundación técnica DAP completa + resumen base de negocio/producto en DBP para que todo cambio nuevo nazca con `REQ-*` |

---

## English

### Goal

Integrate **Deep Business Work (DBP → DAP → DWP)** into an **existing codebase** (*brownfield*), audit how it is built today, separate strengths from gaps, and align the repository without overwriting existing files (`README.md`, `LICENSE`, source code, or prior `AGENTS.md`).

### Step 1 — Non-destructive framework install

#### Option A — Remote one-liner from GitHub (inside your existing repo)

```bash
cd /path/to/your-existing-repo

# Optional: preview every file action without writing to disk (--dry-run)
curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- --dry-run . "Your Project Name"

# Install
curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- . "Your Project Name"
```

*(Override `DBW_REPO=owner/repo DBW_REF=main` if installing from a fork or tag).*

#### Option B — From a local clone of this template

```bash
./scripts/adopt-repo.sh /path/to/your-existing-repo "Your Project Name"
```

#### Installer safety guarantees (`scripts/adopt-repo.sh`)

- **Never overwrites** existing `README.md`, `LICENSE`, source code, tests, or CI workflows.
- Installs `DEEP_*_SPEC.md`, `.dbp/`, `.dap/`, `.dwp/`, and creates only missing skeleton files under `business/`, `product/`, `knowledge/`, `decisions/`, `changes/`, `requirements/`, `validation/`, and `engineering/`.
- **If `AGENTS.md` already exists:** backs up the original at `.dbp/imported/AGENTS.pre-dbw.md`, writes full DBW rules to `.dbp/AGENTS.dbw.md`, and appends a delimited bridge block to `AGENTS.md` without deleting any existing rules.
- **`.gitignore`:** appends `.dwp/plans/`, `.dwp/drafts/`, and `tmp/` only when missing.
- Initializes `dbp.yaml` and `engineering/dap.yaml` with `mode: brownfield` and seeds `validation/adoption-audit.md`.

### Step 2 — Run the audit & alignment workflow with your agent

Open your coding agent in the target repository and paste this kickoff prompt:

```text
Read AGENTS.md, ADOPT_EXISTING_REPO.md, and .dbp/workflows/adopt-existing-repo.md.
Run the brownfield adoption workflow step by step:
1. Ask me first which adoption profile to use (full or fast).
2. Audit the existing codebase, manifests, tests, CI/CD, and docs as evidence (EVD-*).
3. Populate validation/adoption-audit.md separating what works well (keep), drift/inconsistencies, and missing gaps across DAP and DBP.
4. Ask only the minimum high-value questions that code cannot answer, then populate engineering/* and the corresponding DBP baseline artifacts.
5. Propose bounded baseline hygiene adjustments (unified AGENTS.md, .gitignore, .env.example, missing config stubs) for my explicit approval, and package larger code changes as the initial DWP leveling backlog.
```

### Adoption profiles at a glance

| Profile | Best when | Reconstructed scope |
|---------|-----------|---------------------|
| `full` *(Recommended)* | You want end-to-end traceability across current and future product behavior | Complete DAP foundation + reverse-engineered `CAP-*` / `FTR-*` / `REQ-*` backed by `EVD-*` + targeted business interview |
| `fast` | Mature codebase needing immediate governance without backfilling every historical requirement | Complete DAP foundation + lightweight DBP summary so all new work uses `REQ-*` immediately |

### Normative workflows

- End-to-end adoption: [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md)
- Technical codebase audit: [`.dap/workflows/audit-existing-codebase.md`](.dap/workflows/audit-existing-codebase.md)
- Audit report template: [`.dbp/templates/adoption-audit.md`](.dbp/templates/adoption-audit.md)
