#!/bin/bash
# solana-deploy-skill installer
# Copies skill files to ~/.claude/skills/ or project .claude/skills/

set -e

SKILL_DIR="skill"
TARGET_BASE="${1:-$HOME/.claude/skills}"

echo "Installing solana-deploy-skill to $TARGET_BASE..."

mkdir -p "$TARGET_BASE/solana-deploy"

cp -r "$SKILL_DIR"/* "$TARGET_BASE/solana-deploy/"

echo "Done. Add 'solana-deploy' to your main SKILL.md router."
echo "Example router entry:"
echo "- solana-deploy: skill files for safe deployments and upgrades"