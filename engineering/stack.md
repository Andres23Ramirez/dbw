---
type: stack
status: draft
created_at: 2026-09-12
updated_at: 2026-11-03
agent_locale: en
initiative_kind: null
---

# Stack / Stack tecnológico

> ES+EN | Agents: use the **English** section only.

## Español

> Completar con el wizard. **Primero** elegir tipo de iniciativa; los defaults dependen de ese perfil (ver [`.dap/defaults.yaml`](../.dap/defaults.yaml)).

### 1. Tipo de iniciativa (obligatorio)

| Campo | Default mostrado | Elegido | Estado |
|-------|------------------|---------|--------|
| `initiative_kind` | `web_app` (cambiar si aplica) | _TBD_ | pending |

Opciones: `web_app` · `api_only` · `mobile_app` · `multiplatform` · `desktop_app` · `cli_tool` · `library_sdk` · `other`

### 2. Decisiones del perfil (rellenar según kind)

| Paso | Default (si aplica al perfil) | Elegido | Estado / N/A |
|------|-------------------------------|---------|--------------|
| Forma del repo | monorepo | _TBD_ | pending |
| Backend | nestjs (web/api/mobile/multi) | _TBD_ | pending |
| Frontend web | nextjs (web/multi) | _TBD_ | pending |
| Mobile | expo_react_native (mobile/multi) | _TBD_ | pending |
| Desktop | electron (desktop) | _TBD_ | pending |
| CLI / lenguaje | según perfil | _TBD_ | pending |
| Base de datos | postgresql | _TBD_ | pending |
| Estilos web | tailwindcss | _TBD_ | pending |
| Deploy backend | fly.io | _TBD_ | pending |
| Deploy frontend | vercel | _TBD_ | pending |
| Distribución mobile | eas_app_store_play | _TBD_ | pending |

Marcar **N/A** los pasos que el perfil omite (ej. frontend en `api_only`).

### 3. Recomendaciones a confirmar

| Tema | Sugerencia (típica) | Elegido | Estado |
|------|---------------------|---------|--------|
| Herramienta monorepo | pnpm + turborepo | _TBD_ | pending |
| Lenguaje | typescript | _TBD_ | pending |
| Estilo API | REST + OpenAPI | _TBD_ | pending |
| ORM/ODM | prisma / mongoose | _TBD_ | pending |
| Auth | según perfil | _TBD_ | pending |
| Testing | según superficies | _TBD_ | pending |
| CI | GitHub Actions | _TBD_ | pending |

### ADRs

- _Ninguno aún_ — ver [adrs/](adrs/)

## English

> Fill via the wizard. **First** choose initiative kind; defaults depend on that profile (see [`.dap/defaults.yaml`](../.dap/defaults.yaml)).

### 1. Initiative kind (required)

| Field | Shown default | Chosen | Status |
|-------|---------------|--------|--------|
| `initiative_kind` | `web_app` (change if needed) | _TBD_ | pending |

Options: `web_app` · `api_only` · `mobile_app` · `multiplatform` · `desktop_app` · `cli_tool` · `library_sdk` · `other`

### 2. Profile decisions (fill per kind)

| Step | Default (if profile applies) | Chosen | Status / N/A |
|------|------------------------------|--------|--------------|
| Repo shape | monorepo | _TBD_ | pending |
| Backend | nestjs (web/api/mobile/multi) | _TBD_ | pending |
| Web frontend | nextjs (web/multi) | _TBD_ | pending |
| Mobile | expo_react_native (mobile/multi) | _TBD_ | pending |
| Desktop | electron (desktop) | _TBD_ | pending |
| CLI / language | per profile | _TBD_ | pending |
| Database | postgresql | _TBD_ | pending |
| Web styling | tailwindcss | _TBD_ | pending |
| Backend deploy | fly.io | _TBD_ | pending |
| Frontend deploy | vercel | _TBD_ | pending |
| Mobile distribution | eas_app_store_play | _TBD_ | pending |

Mark **N/A** for steps the profile skips (e.g. frontend on `api_only`).

### 3. Recommendations to confirm

| Topic | Typical suggestion | Chosen | Status |
|-------|--------------------|--------|--------|
| Monorepo tool | pnpm + turborepo | _TBD_ | pending |
| Language | typescript | _TBD_ | pending |
| API style | REST + OpenAPI | _TBD_ | pending |
| ORM/ODM | prisma / mongoose | _TBD_ | pending |
| Auth | per profile | _TBD_ | pending |
| Testing | per surfaces | _TBD_ | pending |
| CI | GitHub Actions | _TBD_ | pending |

### ADRs

- _None yet_ — see [adrs/](adrs/)
