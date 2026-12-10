#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${CRAFT_SKILLS_REPO:-https://github.com/Qhojoblink-7/craft-skills.git}"
SCOPE="${1:-global}"
TMP_DIR="$(mktemp -d)"

cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo"

if [ "$SCOPE" = "project" ]; then
  TARGETS=(".agents/skills" ".claude/skills" ".cursor/skills" ".github/skills")
else
  TARGETS=("$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.cursor/skills")
fi

for base in "${TARGETS[@]}"; do
  mkdir -p "$base"
  for skill_dir in "$TMP_DIR/repo/skills/"*; do
    skill_name="$(basename "$skill_dir")"
    rm -rf "$base/$skill_name"
    cp -R "$skill_dir" "$base/$skill_name"
  done
done

echo "Installed backend-intent-craft, frontend-alive-ia, and ui-visual-craft ($SCOPE scope)."
