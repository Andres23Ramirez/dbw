# Workflow: audit-existing-codebase (Brownfield DAP)

## Purpose

Reverse-engineer the *as-is* technical foundation of an existing repository, identify healthy conventions vs drift vs missing pieces, and populate `engineering/*` without inventing unverified choices.

## Preconditions

- Repository already contains source code
- Invoked from [`.dbp/workflows/adopt-existing-repo.md`](../../.dbp/workflows/adopt-existing-repo.md) (or standalone when refreshing DAP against an existing codebase)

---

## Step 1 — Detect delivery shape (`initiative_kind`) and surfaces

Inspect root and workspace manifests to infer `initiative_kind` from [`.dap/defaults.yaml`](../defaults.yaml):

| Signal examples | Typical `initiative_kind` |
|-----------------|---------------------------|
| Web framework (`next`, `remix`, `vite`, `astro`, `angular`, `vue`) + API/server | `web_app` |
| Backend framework (`@nestjs/*`, `fastapi`, `express`, `gin`, `fiber`, `spring`, `rails`) without UI | `api_only` |
| Mobile (`expo`, `react-native`, `flutter`, `.xcodeproj`, `build.gradle` app) + optional API | `mobile_app` |
| Mobile + Web + shared API / shared packages | `multiplatform` |
| `electron`, `@tauri-apps/*`, native desktop | `desktop_app` |
| `bin` entry in `package.json`, `cobra`, `clap`, `typer`, `click` | `cli_tool` |
| Publishable package (`exports`/`main`, PyPI/Cargo/Go module without app runtime) | `library_sdk` |

Always present the detected `initiative_kind` to the human for confirmation before locking profile steps.

---

## Step 2 — Inspect the 6 DAP dimensions

For each dimension, classify findings into **Keep (solid as-is)**, **Drift (inconsistent)**, or **Gap (missing)**:

1. **Stack & Repo Shape (`engineering/stack.md`)**
   - Monorepo vs single-package (`pnpm-workspace.yaml`, `turbo.json`, `nx.json`, `workspaces`, `go.work`, Cargo workspace).
   - Languages, runtimes, frameworks, database/ORM, styling, auth library, test frameworks, CI provider.
2. **Architecture & Boundaries (`engineering/architecture.md`)**
   - Top-level apps/services/packages, layering (controllers/services/repositories, domain modules, feature slices), state management, background jobs, external integrations.
   - Flag circular dependencies, layer bypasses, or undocumented side services as *Drift*.
3. **Client ↔ Server / API Surface (`engineering/fe-be-contract.md`)**
   - REST/OpenAPI, GraphQL, gRPC, tRPC, WebSockets, or library public API surface (`N/A` when not applicable).
   - Auth transport (Bearer JWT, cookies/sessions, API keys), error envelope consistency, pagination, DTO validation, shared types package.
4. **Coding Standards & Quality Gates (`engineering/coding-standards.md`)**
   - Linter/formatter configs (`eslint`, `biome`, `prettier`, `ruff`, `golangci-lint`, `rustfmt`), TypeScript `strict` mode, naming conventions, test layout and coverage commands.
5. **Design System / UI Rules (`engineering/design-system.md`)**
   - If UI is in scope: Tailwind config/tokens, CSS variables, component library (`shadcn/ui`, Radix, MUI, RN theme), accessibility practices—or mark **N/A** for `api_only` / `cli_tool` / non-UI `library_sdk`.
6. **Deployment & Environments (`engineering/deployment.md`)**
   - Hosting/distribution configs (`Dockerfile`, `docker-compose.yml`, `fly.toml`, `vercel.json`, `netlify.toml`, `eas.json`, GitHub Actions deploy workflows, release scripts).
   - Environment variable hygiene (`.env.example` presence vs undocumented `process.env` / `os.Getenv` reads).

---

## Step 3 — Confirm *As-Is* vs *Target* with the human

Instead of running the greenfield stack wizard from blank defaults:

1. Show a compact table of **Detected As-Is** choices + **Missing / Drift** items.
2. Ask the human to confirm:
   - Which detected choices become the **official baseline** (even if they differ from template defaults—e.g., FastAPI + Vite + Railway is 100% valid!).
   - Which missing items should use **recommended defaults** from [`.dap/defaults.yaml`](../defaults.yaml) vs stay deferred to DWP.

---

## Step 4 — Populate `engineering/*` and `dap.yaml`

1. Fill `engineering/overview.md`, `stack.md`, `architecture.md`, `fe-be-contract.md`, `coding-standards.md`, `design-system.md`, and `deployment.md` (English section canonical; sync Spanish if requested or at baseline sign-off).
2. Create `engineering/adrs/ADR-001-adopted-baseline.md` (using [`.dap/templates/adr.md`](../templates/adr.md)) summarizing the adopted stack, why it is kept, and any major technical migrations planned for DWP.
3. Log unresolved non-blocking technical items in [`engineering/open-questions.md`](../../engineering/open-questions.md).
4. Mirror confirmed stack values in [`engineering/dap.yaml`](../../engineering/dap.yaml) (`mode: brownfield`, `chosen.*`).

## Next

Return to [`.dbp/workflows/adopt-existing-repo.md`](../../.dbp/workflows/adopt-existing-repo.md) Step 5 (bounded adjustments) → [validate-dap.md](validate-dap.md) → [ready-for-dwp.md](ready-for-dwp.md).
