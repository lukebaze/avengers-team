#!/usr/bin/env bash
# team-init.sh — bootstrap Team project mới từ avengers-repo
# Usage: team-init.sh <project-name>

set -euo pipefail

PROJECT_NAME="${1:-}"
if [ -z "$PROJECT_NAME" ]; then
  echo "Usage: team-init.sh <project-name>"
  exit 1
fi

if [ -e "$PROJECT_NAME" ]; then
  echo "ERROR: $PROJECT_NAME đã tồn tại"
  exit 1
fi

# Resolve avengers-repo root (script lives in scripts/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SUPER_REPO="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "→ Bootstrapping $PROJECT_NAME từ $SUPER_REPO"

mkdir -p "$PROJECT_NAME"

# Copy curated content (no scripts, no .github)
cp -r "$SUPER_REPO/.claude" "$PROJECT_NAME/.claude"
cp -r "$SUPER_REPO/templates" "$PROJECT_NAME/templates"
cp "$SUPER_REPO/CLAUDE.md" "$PROJECT_NAME/CLAUDE.md"
cp "$SUPER_REPO/.gitignore" "$PROJECT_NAME/.gitignore"

# Symlink master wiki — enables /team-research|brainstorm|new-prd wiki grep
# to work from project cwd. /team-learn writes go to master wiki (intended).
ln -s "$SUPER_REPO/wiki" "$PROJECT_NAME/wiki"
echo "wiki" >> "$PROJECT_NAME/.gitignore"

# Project-level scaffolding
mkdir -p "$PROJECT_NAME"/{research,brainstorm,prd,plans,prototype,build}

# Project README
cat > "$PROJECT_NAME/README.md" <<EOF
# $PROJECT_NAME

Product Consumer AI project — bootstrapped từ \`avengers-team\`.

## Quick start

\`\`\`bash
# Trong Claude Code:
/team-research <topic>
/team-brainstorm <problem>
/team-new-prd $PROJECT_NAME
/team-vibe prd/$PROJECT_NAME.md
/team-eval build/
\`\`\`

Đọc \`CLAUDE.md\` để hiểu Team way.

## Update từ avengers-repo
\`\`\`bash
$SUPER_REPO/scripts/team-sync.sh
\`\`\`
EOF

# Empty retro placeholder
cat > "$PROJECT_NAME/retro.md" <<EOF
# Retro: $PROJECT_NAME

_Fill khi project xong. Sẽ contribute về master wiki/retros/_

## What worked
-

## What didn't
-

## Reusable patterns
-

## Recommendation cho master avengers-repo
-
EOF

# Init git
cd "$PROJECT_NAME"
git init -q
git add -A
git commit -q -m "chore: bootstrap $PROJECT_NAME from avengers-team"

echo ""
echo "✅ Done. Next:"
echo "   cd $PROJECT_NAME"
echo "   claude  # mở Claude Code"
echo "   /team-new-prd $PROJECT_NAME"
