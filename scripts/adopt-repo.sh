#!/usr/bin/env bash
# Non-destructively integrate Deep Business Work (DBP -> DAP -> DWP) into an existing repository.
# Compatible with stock macOS bash 3.2+ and Linux bash.
#
# Usage:
#   Local clone:
#     ./scripts/adopt-repo.sh [--dry-run] [/path/to/existing-repo] ["Initiative Name"]
#
#   Remote one-liner (from inside your existing repository):
#     curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash
#     curl -fsSL https://raw.githubusercontent.com/Andres23Ramirez/dbw/main/scripts/adopt-repo.sh | bash -s -- --dry-run . "My App"

set -euo pipefail

DBW_REPO="${DBW_REPO:-Andres23Ramirez/dbw}"
DBW_REF="${DBW_REF:-main}"

DRY_RUN=0
SOURCE_OVERRIDE=""
POS_TARGET=""
POS_NAME=""
POS_INDEX=0

usage() {
  cat <<EOF
Usage: adopt-repo.sh [options] [target_dir] ["Initiative Name"]

Non-destructively installs the Deep Business Work (DBP -> DAP -> DWP) framework
into an existing repository without overwriting README.md, LICENSE, source code,
or existing AGENTS.md instructions.

Options:
  -n, --dry-run       Preview all actions without modifying any files
  -s, --source <dir>  Use a specific local DBW template directory as source
  -h, --help          Show this help message

Environment overrides (for remote mode):
  DBW_REPO   GitHub owner/repo (default: Andres23Ramirez/dbw)
  DBW_REF    Git branch or tag (default: main)
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -n|--dry-run)
      DRY_RUN=1
      shift
      ;;
    -s|--source)
      if [[ $# -lt 2 ]]; then
        echo "Error: --source requires a directory argument." >&2
        exit 1
      fi
      SOURCE_OVERRIDE="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      while [[ $# -gt 0 ]]; do
        if [[ "$POS_INDEX" -eq 0 ]]; then
          POS_TARGET="$1"
        elif [[ "$POS_INDEX" -eq 1 ]]; then
          POS_NAME="$1"
        fi
        POS_INDEX=$((POS_INDEX + 1))
        shift
      done
      ;;
    -*)
      echo "Error: Unknown option '$1'. Run with --help for usage." >&2
      exit 1
      ;;
    *)
      if [[ "$POS_INDEX" -eq 0 ]]; then
        POS_TARGET="$1"
      elif [[ "$POS_INDEX" -eq 1 ]]; then
        POS_NAME="$1"
      fi
      POS_INDEX=$((POS_INDEX + 1))
      shift
      ;;
  esac
done

TARGET_INPUT="${POS_TARGET:-.}"
if [[ ! -d "$TARGET_INPUT" ]]; then
  echo "Error: Target directory does not exist: $TARGET_INPUT" >&2
  exit 1
fi

TARGET_DIR="$(cd "$TARGET_INPUT" && pwd)"
INITIATIVE_NAME="${POS_NAME:-$(basename "$TARGET_DIR")}"
TODAY="$(date +%Y-%m-%d)"

TMP_CLEANUP=""
cleanup() {
  if [[ -n "$TMP_CLEANUP" && -d "$TMP_CLEANUP" ]]; then
    rm -rf "$TMP_CLEANUP"
  fi
}
trap cleanup EXIT

# Resolve DBW template source directory (local clone vs remote tarball download)
SRC_ROOT=""
if [[ -n "$SOURCE_OVERRIDE" ]]; then
  if [[ ! -d "$SOURCE_OVERRIDE" ]]; then
    echo "Error: --source directory does not exist: $SOURCE_OVERRIDE" >&2
    exit 1
  fi
  SRC_ROOT="$(cd "$SOURCE_OVERRIDE" && pwd)"
else
  SCRIPT_PATH="${BASH_SOURCE[0]:-}"
  if [[ -n "$SCRIPT_PATH" && -f "$SCRIPT_PATH" ]]; then
    CANDIDATE_ROOT="$(cd "$(dirname "$SCRIPT_PATH")/.." && pwd)"
    if [[ -f "$CANDIDATE_ROOT/DEEP_BUSINESS_PLAN_SPEC.md" && -d "$CANDIDATE_ROOT/.dbp/workflows" ]]; then
      SRC_ROOT="$CANDIDATE_ROOT"
    fi
  fi
fi

if [[ -z "$SRC_ROOT" ]]; then
  echo "Downloading DBW template (${DBW_REPO}@${DBW_REF})..."
  TMP_CLEANUP="$(mktemp -d)"
  TARBALL="$TMP_CLEANUP/dbw.tar.gz"
  DOWNLOAD_URL="https://codeload.github.com/${DBW_REPO}/tar.gz/${DBW_REF}"

  if command -v curl >/dev/null 2>&1 && curl -fsSL "$DOWNLOAD_URL" -o "$TARBALL" 2>/dev/null; then
    :
  elif command -v gh >/dev/null 2>&1 && gh api "repos/${DBW_REPO}/tarball/${DBW_REF}" > "$TARBALL" 2>/dev/null; then
    :
  else
    echo "Error: Could not download ${DBW_REPO}@${DBW_REF}. Check network access or clone the template locally." >&2
    exit 1
  fi

  mkdir -p "$TMP_CLEANUP/extracted"
  tar -xzf "$TARBALL" -C "$TMP_CLEANUP/extracted" --strip-components=1
  SRC_ROOT="$TMP_CLEANUP/extracted"
fi

if [[ ! -f "$SRC_ROOT/DEEP_BUSINESS_PLAN_SPEC.md" || ! -d "$SRC_ROOT/.dbp" || ! -d "$SRC_ROOT/.dap" ]]; then
  echo "Error: Invalid DBW template source at $SRC_ROOT" >&2
  exit 1
fi

if [[ "$SRC_ROOT" == "$TARGET_DIR" ]]; then
  echo "Error: Target directory is the DBW template repository itself ($TARGET_DIR)." >&2
  echo "Pass the path to an existing project repository instead." >&2
  exit 1
fi

TEMPLATE_VERSION="$(tr -d '[:space:]' < "$SRC_ROOT/TEMPLATE_VERSION" 2>/dev/null || echo "0.3.0")"

CREATED_COUNT=0
SKIPPED_COUNT=0
UPDATED_COUNT=0

log_action() {
  local kind="$1"
  local rel="$2"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf "  [dry-run] %-10s %s\n" "$kind" "$rel"
  else
    printf "  %-10s %s\n" "$kind" "$rel"
  fi
}

ensure_dir() {
  local dir="$1"
  if [[ ! -d "$dir" ]]; then
    if [[ "$DRY_RUN" -eq 0 ]]; then
      mkdir -p "$dir"
    fi
  fi
}

copy_file_if_missing() {
  local src="$1"
  local dst="$2"
  local rel="${dst#"$TARGET_DIR"/}"

  if [[ -e "$dst" ]]; then
    SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
    return 0
  fi

  ensure_dir "$(dirname "$dst")"
  if [[ "$DRY_RUN" -eq 0 ]]; then
    cp "$src" "$dst"
  fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" "$rel"
}

copy_tree_if_missing() {
  local rel_dir="$1"
  local skip_rel="${2:-}"
  local src_dir="$SRC_ROOT/$rel_dir"

  if [[ ! -d "$src_dir" ]]; then
    return 0
  fi

  while IFS= read -r -d '' src_file; do
    local sub_rel="${src_file#"$SRC_ROOT"/}"
    if [[ -n "$skip_rel" && "$sub_rel" == "$skip_rel" ]]; then
      continue
    fi
    copy_file_if_missing "$src_file" "$TARGET_DIR/$sub_rel"
  done < <(find "$src_dir" -type f -print0 | sort -z)
}

echo "============================================================"
echo "DBW Brownfield Installer (v${TEMPLATE_VERSION})"
echo "Target repository : $TARGET_DIR"
echo "Initiative name   : $INITIATIVE_NAME"
if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "Mode              : DRY RUN (no files will be modified)"
fi
echo "============================================================"

# 1. Core framework specs & adoption guide (never touch README.md or LICENSE)
copy_file_if_missing "$SRC_ROOT/DEEP_BUSINESS_PLAN_SPEC.md" "$TARGET_DIR/DEEP_BUSINESS_PLAN_SPEC.md"
copy_file_if_missing "$SRC_ROOT/DEEP_ARCHITECTURE_PLAN_SPEC.md" "$TARGET_DIR/DEEP_ARCHITECTURE_PLAN_SPEC.md"
copy_file_if_missing "$SRC_ROOT/ADOPT_EXISTING_REPO.md" "$TARGET_DIR/ADOPT_EXISTING_REPO.md"
copy_file_if_missing "$SRC_ROOT/TEMPLATE_VERSION" "$TARGET_DIR/TEMPLATE_VERSION"

# 2. Framework directories (.dbp, .dap, .dwp, .agents/{dbp,dap,dwp})
copy_tree_if_missing ".dbp"
copy_tree_if_missing ".dap"
copy_file_if_missing "$SRC_ROOT/.dwp/README.md" "$TARGET_DIR/.dwp/README.md"
ensure_dir "$TARGET_DIR/.dwp/plans"
ensure_dir "$TARGET_DIR/.dwp/drafts"
if [[ ! -e "$TARGET_DIR/.dwp/plans/.gitkeep" ]]; then
  if [[ "$DRY_RUN" -eq 0 ]]; then touch "$TARGET_DIR/.dwp/plans/.gitkeep"; fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" ".dwp/plans/.gitkeep"
fi
if [[ ! -e "$TARGET_DIR/.dwp/drafts/.gitkeep" ]]; then
  if [[ "$DRY_RUN" -eq 0 ]]; then touch "$TARGET_DIR/.dwp/drafts/.gitkeep"; fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" ".dwp/drafts/.gitkeep"
fi

copy_file_if_missing "$SRC_ROOT/.agents/README.md" "$TARGET_DIR/.agents/README.md"
copy_tree_if_missing ".agents/dbp"
copy_tree_if_missing ".agents/dap"
copy_tree_if_missing ".agents/dwp"

# 3. Project-state skeleton (never overwrite any existing docs)
for state_dir in business product knowledge decisions changes requirements validation; do
  copy_tree_if_missing "$state_dir"
done
copy_tree_if_missing "engineering" "engineering/dap.yaml"

# Seed validation/adoption-audit.md from template if missing
AUDIT_DST="$TARGET_DIR/validation/adoption-audit.md"
AUDIT_TPL="$SRC_ROOT/.dbp/templates/adoption-audit.md"
if [[ ! -e "$AUDIT_DST" && -f "$AUDIT_TPL" ]]; then
  ensure_dir "$TARGET_DIR/validation"
  if [[ "$DRY_RUN" -eq 0 ]]; then
    sed \
      -e "s/^created_at: .*/created_at: ${TODAY}/" \
      -e "s/^updated_at: .*/updated_at: ${TODAY}/" \
      "$AUDIT_TPL" > "$AUDIT_DST"
  fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" "validation/adoption-audit.md"
else
  SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
fi

# 4. Derived status indexes in brownfield mode (only if missing)
if [[ ! -e "$TARGET_DIR/dbp.yaml" ]]; then
  if [[ "$DRY_RUN" -eq 0 ]]; then
    cat > "$TARGET_DIR/dbp.yaml" <<EOF
# Derived DBP status index — NOT the source of truth.
# Update from project-state artifacts under business/, product/, knowledge/,
# decisions/, changes/, requirements/, and validation/.

version: "0.2"
mode: brownfield
adoption_profile: null
status: discovery

domains:
  business:
    status: auditing
  product:
    status: auditing
  requirements:
    status: auditing
  validation:
    status: auditing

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
  fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" "dbp.yaml"
else
  SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
fi

if [[ ! -e "$TARGET_DIR/engineering/dap.yaml" ]]; then
  ensure_dir "$TARGET_DIR/engineering"
  if [[ "$DRY_RUN" -eq 0 ]]; then
    cat > "$TARGET_DIR/engineering/dap.yaml" <<EOF
# Derived DAP status index — NOT the source of truth.
# Update from engineering/* artifacts.

version: "0.2"
mode: brownfield
status: dap_initiated

dbp_version_ref: "0.2"

wizard:
  status: in_progress
  current_step: audit_existing_codebase

domains:
  stack:
    status: auditing
  architecture:
    status: auditing
  contracts:
    status: auditing
  standards:
    status: auditing
  deployment:
    status: auditing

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
  fi
  CREATED_COUNT=$((CREATED_COUNT + 1))
  log_action "create" "engineering/dap.yaml"
else
  SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
fi

# 5. Smart AGENTS.md preservation & bridge
TARGET_AGENTS="$TARGET_DIR/AGENTS.md"
if [[ ! -e "$TARGET_AGENTS" ]]; then
  copy_file_if_missing "$SRC_ROOT/AGENTS.md" "$TARGET_AGENTS"
elif grep -q "DEEP_BUSINESS_PLAN_SPEC.md" "$TARGET_AGENTS" 2>/dev/null; then
  SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
  log_action "preserve" "AGENTS.md (already contains DBW rules)"
else
  ensure_dir "$TARGET_DIR/.dbp/imported"
  if [[ ! -e "$TARGET_DIR/.dbp/imported/AGENTS.pre-dbw.md" ]]; then
    if [[ "$DRY_RUN" -eq 0 ]]; then
      cp "$TARGET_AGENTS" "$TARGET_DIR/.dbp/imported/AGENTS.pre-dbw.md"
    fi
    CREATED_COUNT=$((CREATED_COUNT + 1))
    log_action "backup" ".dbp/imported/AGENTS.pre-dbw.md"
  fi
  copy_file_if_missing "$SRC_ROOT/AGENTS.md" "$TARGET_DIR/.dbp/AGENTS.dbw.md"

  if [[ "$DRY_RUN" -eq 0 ]]; then
    cat >> "$TARGET_AGENTS" <<'EOF'

<!-- DBW-ADOPTION-BRIDGE:START -->
---

## Deep Business Work (DBP → DAP → DWP) — Brownfield Integration

This repository uses **Deep Business Work**. Keep existing repository rules above intact and follow DBW governance:

- Core principle: **The agent owns the process. Humans own the decisions.**
- Existing code is **evidence (`EVD-*`)** and technical *as-is* state—never silent business approval (`DEC-*`).
- Full DBW repository rules: [`.dbp/AGENTS.dbw.md`](.dbp/AGENTS.dbw.md) (pre-DBW backup saved at [`.dbp/imported/AGENTS.pre-dbw.md`](.dbp/imported/AGENTS.pre-dbw.md)).
- Normative specs: [`DEEP_BUSINESS_PLAN_SPEC.md`](DEEP_BUSINESS_PLAN_SPEC.md), [`DEEP_ARCHITECTURE_PLAN_SPEC.md`](DEEP_ARCHITECTURE_PLAN_SPEC.md).
- To complete or review repository adoption, follow [`.dbp/workflows/adopt-existing-repo.md`](.dbp/workflows/adopt-existing-repo.md) and [`validation/adoption-audit.md`](validation/adoption-audit.md).
<!-- DBW-ADOPTION-BRIDGE:END -->
EOF
  fi
  UPDATED_COUNT=$((UPDATED_COUNT + 1))
  log_action "bridge" "AGENTS.md (preserved original + appended DBW section)"
fi

# 6. Safe .gitignore merge
GITIGNORE_FILE="$TARGET_DIR/.gitignore"
MISSING_IGNORES=()
for entry in ".dwp/plans/" ".dwp/drafts/" "tmp/"; do
  if [[ ! -f "$GITIGNORE_FILE" ]] || ! grep -Fqx "$entry" "$GITIGNORE_FILE" 2>/dev/null; then
    MISSING_IGNORES+=("$entry")
  fi
done

if [[ "${#MISSING_IGNORES[@]}" -gt 0 ]]; then
  if [[ "$DRY_RUN" -eq 0 ]]; then
    {
      if [[ -f "$GITIGNORE_FILE" && -s "$GITIGNORE_FILE" ]]; then
        printf "\n"
      fi
      printf "# Deep Business Work (DBW / DWP working state)\n"
      for item in "${MISSING_IGNORES[@]}"; do
        printf "%s\n" "$item"
      done
    } >> "$GITIGNORE_FILE"
  fi
  UPDATED_COUNT=$((UPDATED_COUNT + 1))
  log_action "merge" ".gitignore (+${#MISSING_IGNORES[@]} entries)"
else
  SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
fi

# 7. Annotate business/overview.md with adoption metadata if untouched
OVERVIEW_FILE="$TARGET_DIR/business/overview.md"
if [[ -f "$OVERVIEW_FILE" ]] && ! grep -q "Initiative / Iniciativa:" "$OVERVIEW_FILE" 2>/dev/null; then
  if [[ "$DRY_RUN" -eq 0 ]]; then
    printf '\n<!-- Initiative / Iniciativa: %s | mode: brownfield | from template v%s | adopted %s -->\n' \
      "$INITIATIVE_NAME" "$TEMPLATE_VERSION" "$TODAY" >> "$OVERVIEW_FILE"
  fi
  UPDATED_COUNT=$((UPDATED_COUNT + 1))
elif [[ "$DRY_RUN" -eq 1 && ! -f "$OVERVIEW_FILE" ]]; then
  log_action "annotate" "business/overview.md (brownfield metadata)"
fi

echo "------------------------------------------------------------"
echo "Summary: ${CREATED_COUNT} created, ${UPDATED_COUNT} merged/updated, ${SKIPPED_COUNT} existing preserved."
echo ""
echo "Next step — open your AI coding agent in '$TARGET_DIR' and paste:"
echo ""
echo "  Lee AGENTS.md, ADOPT_EXISTING_REPO.md y .dbp/workflows/adopt-existing-repo.md."
echo "  Ejecuta el flujo de adopción brownfield paso a paso: pregúntame primero el perfil"
echo "  (full vs fast), analiza el código actual, documenta qué está bien, inconsistencias"
echo "  y qué falta en validation/adoption-audit.md, y guíame para ajustar el repositorio."
echo "============================================================"
