#!/usr/bin/env bash
# team-sync.sh — diff-only report giữa local project và master avengers-repo
# KHÔNG ghi đè. PO tự copy file nào muốn pull.
# Usage: chạy trong root của project con.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUPER_REPO="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -f "$SUPER_REPO/CLAUDE.md" ] || [ ! -d "$SUPER_REPO/.claude" ]; then
  echo "ERROR: avengers-repo không hợp lệ tại $SUPER_REPO (thiếu CLAUDE.md hoặc .claude/)"
  exit 1
fi

if [ ! -f "CLAUDE.md" ] || [ ! -d ".claude" ]; then
  echo "ERROR: chạy lệnh này trong root  project (cần CLAUDE.md + .claude/)"
  exit 1
fi

echo "→ So sánh local vs $SUPER_REPO"
echo ""

CHANGED=0
for path in CLAUDE.md .claude templates; do
  if [ ! -e "$SUPER_REPO/$path" ]; then continue; fi
  if [ ! -e "$path" ]; then
    echo "🆕 MISSING local: $path"
    echo "   → cp -r $SUPER_REPO/$path $path"
    CHANGED=1
    continue
  fi

  if diff -rq "$SUPER_REPO/$path" "$path" 2>/dev/null > /tmp/team-sync-diff.txt; then
    echo "✓ $path — unchanged"
  else
    CHANGED=1
    echo ""
    echo "📝 DIFF in $path:"
    cat /tmp/team-sync-diff.txt | sed 's/^/   /'
    echo ""
    echo "   → review từng file rồi cp thủ công nếu muốn pull master version"
  fi
done

rm -f /tmp/team-sync-diff.txt

if [ $CHANGED -eq 0 ]; then
  echo ""
  echo "✅ Project đã sync với master."
else
  echo ""
  echo "⚠️  Có diff. KHÔNG tự overwrite — review trước khi copy."
fi
