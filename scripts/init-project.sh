#!/usr/bin/env bash
# Reset derived indexes for a new initiative created from this template.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

INITIATIVE_NAME="${1:-}"
if [[ -z "$INITIATIVE_NAME" ]]; then
  echo "Usage: ./scripts/init-project.sh \"Initiative Name\""
  exit 1
fi

TODAY="$(date +%Y-%m-%d)"
TEMPLATE_VERSION="$(tr -d '[:space:]' < TEMPLATE_VERSION 2>/dev/null || echo "0.0.0")"

cat > dbp.yaml <<EOF
# Derived DBP status index — NOT the source of truth.
# Update from project-state artifacts under business/, product/, knowledge/,
# decisions/, changes/, requirements/, and validation/.

version: "0.2"
mode: greenfield
adoption_profile: null
status: initiated

domains:
  business:
    status: not_started
  product:
    status: not_started
  requirements:
    status: not_started
  validation:
    status: not_started

confidence:
  customer: unknown
  problem: unknown
  pricing: unknown
  revenue_model: unknown

readiness:
  status: not_ready
  blockers: 0

counts:
  evidence: 0
  insights: 0
  assumptions: 0
  decisions: 0
  changes: 0
  requirements: 0
  risks: 0
EOF

cat > engineering/dap.yaml <<EOF
# Derived DAP status index — NOT the source of truth.
# Update from engineering/* artifacts.

version: "0.2"
mode: greenfield
status: not_started

dbp_version_ref: "0.2"

wizard:
  status: not_started
  current_step: null

domains:
  stack:
    status: not_started
  architecture:
    status: not_started
  contracts:
    status: not_started
  standards:
    status: not_started
  deployment:
    status: not_started

readiness:
  status: not_ready
  blockers: 0

chosen:
  initiative_kind: null
  repo_shape: null
  backend: null
  frontend: null
  mobile: null
  desktop: null
  database: null
  styling: null
  backend_deploy: null
  frontend_deploy: null
  mobile_distribution: null
  desktop_distribution: null
  cli_runtime: null
  package_language: null
  packaging: null
EOF

# Light touch on overview: ensure initiative name appears in English summary note area without inventing business facts.
if [[ -f business/overview.md ]]; then
  if ! grep -q "Initiative / Iniciativa:" business/overview.md; then
    printf '\n<!-- Initiative / Iniciativa: %s | from template v%s | inited %s -->\n' \
      "$INITIATIVE_NAME" "$TEMPLATE_VERSION" "$TODAY" >> business/overview.md
  fi
fi

# Ensure dwp working dirs stay empty of plans
mkdir -p .dwp/plans .dwp/drafts
find .dwp/plans .dwp/drafts -type f ! -name '.gitkeep' ! -name 'README.md' -delete 2>/dev/null || true
touch .dwp/plans/.gitkeep .dwp/drafts/.gitkeep

echo "Initialized initiative: $INITIATIVE_NAME"
echo "Template version: $TEMPLATE_VERSION"
echo "Next: follow .dbp/workflows/start-dbp.md"
echo "See USE_THIS_TEMPLATE.md for the full checklist."
