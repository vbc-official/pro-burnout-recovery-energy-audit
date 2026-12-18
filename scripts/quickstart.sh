#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="495"
SKILL_SLUG="pro-burnout-recovery-energy-audit"
REPO_URL="https://github.com/vbc-official/pro-burnout-recovery-energy-audit.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Current Symptoms & Duration" "How long exhaustion has lasted and primary signs (insomnia, cynicism, inability to focus, irritability)."
  printf '  - %s: %s\n' "Weekly Commitments Inventory" "Work hours, caregiving/personal obligations, side projects, and commute/on-call load."
  printf '  - %s: %s\n' "Top Suspected Stressors" "Unclear expectations, toxic dynamics, constant context-switching, or lack of autonomy."
  printf '  - %s: %s\n' "Constraints & Runway" "Whether PTO/leave is available, financial flexibility, and immediate non-negotiable duties."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Energy Gain/Drain & Control Audit matrix."
  printf '%s\n' "2. [ ] 30-Day Load Triage & Commitment Pause list."
  printf '%s\n' "3. [ ] Manager/stakeholder workload-recalibration script."
  printf '%s\n' "4. [ ] 4-Week Recovery Plan and personal Early-Warning Dashboard."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
