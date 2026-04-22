#!/usr/bin/env bash
# Install this skill into ~/.claude/skills/
# Run from inside the cloned repo: bash install.sh

set -euo pipefail

SKILL_NAME="self-evolving-agent"
SKILLS_DIR="${HOME}/.claude/skills"
TARGET="${SKILLS_DIR}/${SKILL_NAME}"

mkdir -p "${SKILLS_DIR}"

if [ -e "${TARGET}" ]; then
  echo "Skill already installed at ${TARGET}"
  echo "To update: cd ${TARGET} && git pull"
  exit 1
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -r "${REPO_ROOT}" "${TARGET}"

echo "Installed ${SKILL_NAME} to ${TARGET}"
echo "Start a new Claude Code session to activate."
