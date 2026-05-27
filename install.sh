#!/usr/bin/env bash
# install.sh — Install Kiro-BugHunter agent
set -e

REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

mkdir -p "$HOME/.kiro/agents" "$HOME/.kiro/skills/bughunter" "$HOME/.kiro/prompts"

echo "Installing Kiro-BugHunter from $REPO_DIR"

# Install skills
for skill_dir in "$REPO_DIR/skills"/*/; do
  skill_name="$(basename "$skill_dir")"
  mkdir -p "$HOME/.kiro/skills/bughunter/$skill_name"
  cp "$skill_dir/SKILL.md" "$HOME/.kiro/skills/bughunter/$skill_name/SKILL.md"
done
echo "  ✓ 51 skills installed"

# Install prompt
cp "$REPO_DIR/prompts/bughunter.md" "$HOME/.kiro/prompts/bughunter.md"
echo "  ✓ Prompt installed"

# Install agent (update path to match user's home)
sed "s|/home/anny-ribeiro|$HOME|g" "$REPO_DIR/agents/bughunter.json" > "$HOME/.kiro/agents/bughunter.json"
echo "  ✓ Agent config installed"

echo ""
echo "✓ Kiro-BugHunter installed!"
echo "  Activate with: Ctrl+Shift+B or /agent bughunter"
