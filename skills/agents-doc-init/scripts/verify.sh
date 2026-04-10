#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
SKILL_DIR="$ROOT_DIR/skills/agents-doc-init"

fail() {
  echo "[FAIL] $1" >&2
  echo "What failed: $2" >&2
  echo "Why it matters: $3" >&2
  echo "How to fix:" >&2
  echo "- $4" >&2
  if [[ -n "${5:-}" ]]; then
    echo "- $5" >&2
  fi
  exit 1
}

check_file() {
  local path="$1"
  [[ -f "$path" ]] || fail \
    "FILE_MISSING" \
    "Missing required file: ${path#$ROOT_DIR/}" \
    "The published skill bundle is incomplete." \
    "Create ${path#$ROOT_DIR/} with the expected content."
}

echo "Verifying agents-doc-init standalone repository..." >&2

check_file "$ROOT_DIR/README.md"
check_file "$ROOT_DIR/README.zh-CN.md"
check_file "$ROOT_DIR/AGENTS.md"
check_file "$SKILL_DIR/SKILL.md"
check_file "$SKILL_DIR/references/design-rules.md"
check_file "$SKILL_DIR/references/doc-templates.md"
check_file "$SKILL_DIR/references/retrieval-policy.md"
check_file "$SKILL_DIR/references/compatibility-policy.md"
check_file "$SKILL_DIR/references/enforcement-model.md"
check_file "$SKILL_DIR/scripts/verify.sh"

grep -q '^name: agents-doc-init$' "$SKILL_DIR/SKILL.md" || fail \
  "FRONTMATTER_NAME" \
  "skills/agents-doc-init/SKILL.md is missing the expected name field." \
  "The skill would not be discoverable under the correct slug." \
  "Set the frontmatter line to: name: agents-doc-init"

grep -q '^description: Use when ' "$SKILL_DIR/SKILL.md" || fail \
  "FRONTMATTER_DESCRIPTION" \
  "The skill description does not use the expected trigger-oriented format." \
  "Trigger-oriented descriptions make skill activation more reliable." \
  "Rewrite the description so it starts with 'Use when ...'."

grep -q '^### agents-doc-init$' "$ROOT_DIR/README.md" || fail \
  "README_ENTRY" \
  "README.md does not list agents-doc-init in the available skills section." \
  "The standalone repository should advertise the published skill." \
  "Add a '### agents-doc-init' entry to README.md."

grep -q 'Use when a repository needs an agent-facing documentation system' "$ROOT_DIR/README.md" || fail \
  "README_EN_DESCRIPTION" \
  "README.md is missing the expected English description for agents-doc-init." \
  "The primary README should advertise the published skill in English." \
  "Restore the English agents-doc-init description in README.md."

grep -q 'CLAUDE.md compatibility import shim' "$ROOT_DIR/README.md" || fail \
  "README_EN_COMPAT" \
  "README.md does not describe the current CLAUDE.md compatibility contract." \
  "The primary README should match the published import-shim strategy." \
  "Update README.md to mention the CLAUDE.md compatibility import shim."

grep -q '^### agents-doc-init$' "$ROOT_DIR/README.zh-CN.md" || fail \
  "README_ZH_ENTRY" \
  "README.zh-CN.md does not list agents-doc-init in the available skills section." \
  "The Chinese companion README should advertise the published skill." \
  "Add a '### agents-doc-init' entry to README.zh-CN.md."

grep -q '用于为仓库建立并持续维护面向 AI coding agent 的文档体系' "$ROOT_DIR/README.zh-CN.md" || fail \
  "README_ZH_DESCRIPTION" \
  "README.zh-CN.md is missing the expected Chinese description for agents-doc-init." \
  "The Chinese companion README should match the published skill description style used here." \
  "Restore the Chinese agents-doc-init description in README.zh-CN.md."

grep -q '`CLAUDE.md` 导入兼容文件' "$ROOT_DIR/README.zh-CN.md" || fail \
  "README_ZH_COMPAT" \
  "README.zh-CN.md does not describe the current CLAUDE.md compatibility contract." \
  "The Chinese README should match the published import-shim strategy." \
  "Update README.zh-CN.md to mention the CLAUDE.md import compatibility file."

grep -q 'Documentation Contract' "$SKILL_DIR/SKILL.md" || fail \
  "CONTRACT_SECTION" \
  "SKILL.md does not define the required Documentation Contract section." \
  "The target repositories need a compact contract block for ongoing enforcement." \
  "Add the Documentation Contract section back to SKILL.md."

grep -q 'CLAUDE.md Compatibility' "$SKILL_DIR/SKILL.md" || fail \
  "COMPAT_SECTION" \
  "SKILL.md does not define the current CLAUDE.md compatibility contract." \
  "The skill must specify the import-shim behavior it generates and verifies." \
  "Add the CLAUDE.md Compatibility section back to SKILL.md."

grep -q '@AGENTS.md' "$SKILL_DIR/references/compatibility-policy.md" || fail \
  "COMPAT_SHIM" \
  "The compatibility policy file is missing the required import shim text." \
  "The skill needs one exact CLAUDE.md shim contract that can be verified reliably." \
  "Restore the exact @AGENTS.md shim text in references/compatibility-policy.md."

grep -q 'Do not load docs/log.md in full; retrieve only the relevant slices by date, keyword, or topic\.' "$SKILL_DIR/references/retrieval-policy.md" || fail \
  "RETRIEVAL_STATEMENT" \
  "The retrieval policy file is missing the fixed statement for docs/log.md." \
  "The generated repositories need one exact statement that can be linted reliably." \
  "Restore the fixed retrieval statement in references/retrieval-policy.md."

echo "[PASS] agents-doc-init standalone repository looks complete." >&2
