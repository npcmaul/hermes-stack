#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
FAILURES=0

fail() {
  echo "[FAIL] $1" >&2
  FAILURES=$((FAILURES + 1))
}

pass() {
  echo "[PASS] $1"
}

if git -C "$TARGET_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  # 1. Whitespace and merge conflict markers
  if git -C "$TARGET_DIR" diff --check >/dev/null 2>&1 && git -C "$TARGET_DIR" diff --cached --check >/dev/null 2>&1; then
    pass "No whitespace errors or merge conflict markers"
  else
    fail "Whitespace errors or merge conflict markers found in git diff"
  fi

  # 2. Sensitive files tracked or untracked
  SENSITIVE_FILES="$(git -C "$TARGET_DIR" ls-files --cached --others --exclude-standard | grep -E '(^|/)\.env(\.|$)|\.pem$|\.key$|id_rsa|id_ed25519|credentials\.json|auth\.json|(state|kanban|openbot)\.db' || true)"
  if [[ -z "$SENSITIVE_FILES" ]]; then
    pass "No sensitive credential/key/env/db files tracked or untracked"
  else
    fail "Sensitive files detected: $SENSITIVE_FILES"
  fi

  # 3. Anti-cheating markers in code diffs
  CODE_DIFF_ADDED="$((git -C "$TARGET_DIR" diff -U0 -- . ':!*.md' ':!scripts/verify-hygiene.sh'; git -C "$TARGET_DIR" diff --cached -U0 -- . ':!*.md' ':!scripts/verify-hygiene.sh') | grep -E '^\+[^+]' || true)"
  CHEAT_HITS="$(printf '%s\n' "$CODE_DIFF_ADDED" | grep -E 'pytest\.mark\.(skip|xfail)|@unittest\.skip|it\.skip\(|test\.skip\(|describe\.skip\(|assert\s+True\b' || true)"
  if [[ -z "$CHEAT_HITS" ]]; then
    pass "No anti-cheating markers added in code diff"
  else
    fail "Anti-cheating violation in diff: $CHEAT_HITS"
  fi

  # 4. High-confidence raw secret patterns across repository files
  SECRET_HITS="$(grep -rnE '(AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|sk-[A-Za-z0-9]{20,}|BEGIN (RSA|OPENSSH|EC) PRIVATE KEY)' "$TARGET_DIR" --exclude-dir=.git --exclude=verify-hygiene.sh || true)"
  if [[ -z "$SECRET_HITS" ]]; then
    pass "No raw secret/key patterns found"
  else
    fail "Potential raw secret pattern detected"
  fi
else
  echo "[INFO] Not a Git repository: $TARGET_DIR (running static scans only)"
fi

# 5. Zero hardcoded personal /home/<user> path leaks (allow generic placeholder /home/<user>)
HOME_LEAKS="$(grep -rnE '/home/[a-zA-Z0-9._-]+' "$TARGET_DIR" --exclude-dir=.git --exclude=verify-hygiene.sh || true)"
if [[ -z "$HOME_LEAKS" ]]; then
  pass "Zero hardcoded personal /home/<user> paths"
else
  fail "Hardcoded local home path leak found: $HOME_LEAKS"
fi

# 6. Zero em dashes or en dashes in Markdown files
MD_DASH_HITS="$(grep -rnE '—|–' "$TARGET_DIR" --include='*.md' || true)"
if [[ -z "$MD_DASH_HITS" ]]; then
  pass "Zero em/en dashes in Markdown documentation"
else
  fail "Non-plain dash found in Markdown: $MD_DASH_HITS"
fi

# 7. Valid JSON syntax for all prototype contract schemas
JSON_FILES_FOUND=0
while IFS= read -r -d '' json_file; do
  JSON_FILES_FOUND=1
  if python3 -m json.tool "$json_file" >/dev/null 2>&1; then
    pass "Valid JSON contract: ${json_file#"$TARGET_DIR"/}"
  else
    fail "Invalid JSON syntax: ${json_file#"$TARGET_DIR"/}"
  fi
done < <(find "$TARGET_DIR/contracts" -type f -name '*.json' -print0 2>/dev/null || true)

if [[ "$JSON_FILES_FOUND" -eq 0 ]]; then
  fail "No JSON contract files found under contracts/"
fi

# 8. Valid YAML syntax for all prototype config files
YAML_FILES_FOUND=0
while IFS= read -r -d '' yaml_file; do
  YAML_FILES_FOUND=1
  if python3 -c "import sys, yaml; yaml.safe_load(open(sys.argv[1], encoding='utf-8'))" "$yaml_file" >/dev/null 2>&1; then
    pass "Valid YAML prototype config: ${yaml_file#"$TARGET_DIR"/}"
  else
    fail "Invalid YAML syntax (or PyYAML unavailable): ${yaml_file#"$TARGET_DIR"/}"
  fi
done < <(find "$TARGET_DIR/config" -type f \( -name '*.yaml' -o -name '*.yml' \) -print0 2>/dev/null || true)

if [[ "$YAML_FILES_FOUND" -eq 0 ]]; then
  fail "No YAML prototype files found under config/"
fi

if [[ "$FAILURES" -gt 0 ]]; then
  echo "HYGIENE GATE: FAIL ($FAILURES issue(s))" >&2
  exit 2
fi

echo "HYGIENE GATE: PASS"
