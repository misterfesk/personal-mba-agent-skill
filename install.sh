#!/usr/bin/env bash
# install.sh — One-command installer for the Personal MBA Agent Skill
# Usage: curl -sSL https://raw.githubusercontent.com/misterfesk/personal-mba-agent-skill/main/install.sh | bash
set -euo pipefail

SKILL_NAME="personal-mba"
HERMES_SKILLS_DIR="${HOME}/.hermes/skills/research/${SKILL_NAME}"
REPO_URL="https://github.com/misterfesk/personal-mba-agent-skill.git"

echo "=== Personal MBA Agent Skill Installer ==="
echo ""

# Check if git is available
if ! command -v git &>/dev/null; then
    echo "ERROR: git is required but not found. Install git first."
    exit 1
fi

# Create skills directory if needed
mkdir -p "${HERMES_SKILLS_DIR}"

# Check if already installed
if [ -f "${HERMES_SKILLS_DIR}/SKILL.md" ]; then
    echo "Skill already installed at: ${HERMES_SKILLS_DIR}"
    echo "To update, delete the directory and re-run:"
    echo "  rm -rf ${HERMES_SKILLS_DIR}"
    echo "  curl -sSL https://raw.githubusercontent.com/misterfesk/personal-mba-agent-skill/main/install.sh | bash"
    exit 0
fi

# Clone to temp dir and copy only what's needed
TEMP_DIR=$(mktemp -d)
trap 'rm -rf ${TEMP_DIR}' EXIT

echo "Downloading skill..."
git clone --depth 1 --quiet "${REPO_URL}" "${TEMP_DIR}"

echo "Installing to ${HERMES_SKILLS_DIR}..."
cp -r "${TEMP_DIR}/skills" "${HERMES_SKILLS_DIR}/"
cp "${TEMP_DIR}/SKILL.md" "${HERMES_SKILLS_DIR}/"
cp "${TEMP_DIR}/AGENTS.md" "${HERMES_SKILLS_DIR}/"
cp "${TEMP_DIR}/README.md" "${HERMES_SKILLS_DIR}/"
cp "${TEMP_DIR}/LICENSE.md" "${HERMES_SKILLS_DIR}/"

echo ""
echo "✓ Personal MBA skill installed successfully!"
echo ""
echo "Location: ${HERMES_SKILLS_DIR}"
echo "Concepts: $(find ${HERMES_SKILLS_DIR}/skills -name '*.json' | wc -l) business concepts"
echo ""
echo "Your agent can now load this skill with: skill_view(name='personal-mba')"
echo ""
echo "Pro tip: Buy the book at https://personalmba.com/#buy"
echo "         This skill is a reference — the book is the real education."
