# Use this template / Usar esta plantilla

> ES+EN | Agents: use the **English** section only.

## Español

### Objetivo

Crear un **repositorio nuevo** para una iniciativa, a partir de este template, sin arrastrar estado de otro proyecto.

> **¿Tu proyecto ya existe y tiene código?** No uses este flujo *greenfield*; usa [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) y `scripts/adopt-repo.sh`.

### Opción A — GitHub Template (recomendado)

1. En GitHub: **Use this template** → *Create a new repository*.
2. Pon el **nombre de la iniciativa** (no dejes el nombre del template).
3. Clona el repo nuevo.
4. Ejecuta el ritual de init (abajo).

Para que “Use this template” exista, el repo origen debe tener activado **Template repository** en *Settings → General*.

### Opción B — Clone y renombrar

```bash
git clone <url-del-template> mi-iniciativa
cd mi-iniciativa
# Si clonaste el template completo (no "Use this template"), limpia el remote:
git remote remove origin   # luego añade el remote de la iniciativa
```

Renombra la carpeta / el repo al nombre del proyecto.

### Ritual de init (obligatorio)

Sigue [`.dbp/workflows/init-project.md`](.dbp/workflows/init-project.md) o ejecuta:

```bash
./scripts/init-project.sh "Nombre de la iniciativa"
```

Eso debe:

- Confirmar que no hay estado de negocio/producto inventado (placeholders `_TBD_`).
- Resetear índices derivados (`dbp.yaml`, `engineering/dap.yaml`) a estado inicial.
- Resetear readiness DBP/DAP a `not_ready`.
- Dejar anotado el nombre del proyecto (opcional en `business/overview.md`).
- Recordar la versión del template (`TEMPLATE_VERSION`).

Luego:

1. `start-dbp` → discovery  
2. Tras DBP aprobado → DAP wizard  
3. Tras DAP aprobado → DWP oficial ([init.md](https://deepworkplan.com/init.md))

### Qué no copiar a una iniciativa

- Historial de diseño ajeno al framework  
- Secretos, `.env`, cuentas Fly/Vercel  
- Planes `.dwp/plans` / drafts de otro proyecto  
- Decisiones `DEC-*` / requisitos `REQ-*` de otra iniciativa  

### Licencia

MIT — ver [`LICENSE`](LICENSE).

---

## English

### Goal

Create a **new repository** for an initiative from this template, without carrying over another project’s state.

> **Already have an existing repository with code?** Do not use this greenfield flow; follow [`ADOPT_EXISTING_REPO.md`](ADOPT_EXISTING_REPO.md) and `scripts/adopt-repo.sh`.

### Option A — GitHub Template (recommended)

1. On GitHub: **Use this template** → *Create a new repository*.
2. Name it after the **initiative** (not the template name).
3. Clone the new repo.
4. Run the init ritual (below).

The source repo must have **Template repository** enabled under *Settings → General*.

### Option B — Clone and rename

```bash
git clone <template-url> my-initiative
cd my-initiative
git remote remove origin   # then add the initiative remote
```

Rename the folder / repo to the project name.

### Init ritual (required)

Follow [`.dbp/workflows/init-project.md`](.dbp/workflows/init-project.md) or run:

```bash
./scripts/init-project.sh "Initiative Name"
```

This should:

- Confirm business/product state is still placeholders (`_TBD_`).
- Reset derived indexes (`dbp.yaml`, `engineering/dap.yaml`) to initial state.
- Reset DBP/DAP readiness to `not_ready`.
- Optionally note the project name in `business/overview.md`.
- Record the template version (`TEMPLATE_VERSION`).

Then:

1. `start-dbp` → discovery  
2. After DBP approval → DAP wizard  
3. After DAP approval → official DWP ([init.md](https://deepworkplan.com/init.md))

### Do not carry into an initiative

- Unrelated design chat history  
- Secrets, `.env`, cloud account wiring  
- Another project’s `.dwp/plans` / drafts  
- Another initiative’s `DEC-*` / `REQ-*`  

### License

MIT — see [`LICENSE`](LICENSE).
