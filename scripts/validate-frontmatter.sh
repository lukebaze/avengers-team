#!/usr/bin/env bash
# validate-frontmatter.sh — check agents/commands có frontmatter cơ bản
set -euo pipefail

FAIL=0

check_file() {
  local f="$1"
  local required="$2"

  if ! head -1 "$f" | grep -q "^---$"; then
    echo "❌ $f — missing frontmatter opening ---"
    FAIL=1
    return
  fi

  for field in $required; do
    if ! sed -n '1,/^---$/p' "$f" | grep -q "^${field}:"; then
      echo "❌ $f — missing frontmatter field: $field"
      FAIL=1
    fi
  done
}

# Commands: name + description
for f in .claude/commands/*.md; do
  [ -f "$f" ] || continue
  check_file "$f" "name description"
done

# Agents: at least name (description varies by source)
for f in .claude/agents/*.md; do
  [ -f "$f" ] || continue
  check_file "$f" "name"
done

if [ $FAIL -eq 0 ]; then
  echo "✅ Frontmatter validation passed"
else
  exit 1
fi
