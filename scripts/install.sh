#!/usr/bin/env bash
# Install agents and skills globally for the current user


set -e


REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLAUDE_HOME="${HOME}/.claude"


echo "Installing AI Agent Base globally..."
echo ""


# Create directories
mkdir -p "${CLAUDE_HOME}/agents"
mkdir -p "${CLAUDE_HOME}/skills"


# Copy agents
echo "→ Installing agents..."
if [ -d "${REPO_ROOT}/.claude/agents" ]; then
    cp -r "${REPO_ROOT}/.claude/agents/"*.md "${CLAUDE_HOME}/agents/" 2>/dev/null || true
    AGENT_COUNT=$(ls -1 "${CLAUDE_HOME}/agents/"*.md 2>/dev/null | wc -l)
    echo "  ✓ Installed ${AGENT_COUNT} agents"
else
    echo "  ⚠ No agents found in .claude/agents/ - run sync-agents.py first"
fi


# Copy skills
echo ""
echo "→ Installing skills..."
if [ -d "${REPO_ROOT}/.claude/skills" ]; then
    for skill_dir in "${REPO_ROOT}/.claude/skills"/*; do
        if [ -d "${skill_dir}" ]; then
            skill_name=$(basename "${skill_dir}")
            cp -r "${skill_dir}" "${CLAUDE_HOME}/skills/"
            echo "  ✓ Installed skill: ${skill_name}"
        fi
    done
else
    echo "  ⚠ No skills found in .claude/skills/"
fi


echo ""
echo "✓ Installation complete"
echo ""
echo "Installed to: ${CLAUDE_HOME}"
echo ""
echo "Available agents:"
ls -1 "${CLAUDE_HOME}/agents/"*.md 2>/dev/null | xargs -n1 basename | sed 's/.md$//' | sed 's/^/  - /' || echo "  (none)"
echo ""
echo "Available skills:"
ls -1d "${CLAUDE_HOME}/skills"/*/ 2>/dev/null | xargs -n1 basename | sed 's/^/  - /' || echo "  (none)"
echo ""
echo "Usage:"
echo "  /agents              - List available agents"
echo "  /summarize [filter]  - Summarize content with optional perspective filter"
echo ""