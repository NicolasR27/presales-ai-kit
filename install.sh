#!/bin/bash
# Installs the presales skills for Claude Code and/or Gemini CLI. Safe to run twice.
set -e
cd "$(dirname "$0")"
MARK="<!-- presales-ai-kit -->"
if command -v claude >/dev/null || [ -d ~/.claude ]; then
  mkdir -p ~/.claude/skills && cp -R skills/* ~/.claude/skills/
  if ! grep -qs "$MARK" ~/.claude/CLAUDE.md; then
    { echo; echo "$MARK"; cat RULES.md; } >> ~/.claude/CLAUDE.md
  fi
  [ -f ~/.claude/presales-memory.md ] || cp MEMORY.md ~/.claude/presales-memory.md
  echo "✅ Claude Code: 8 skills in ~/.claude/skills, rules in ~/.claude/CLAUDE.md, memory in ~/.claude/presales-memory.md"
fi
if command -v gemini >/dev/null || [ -d ~/.gemini ]; then
  mkdir -p ~/.gemini
  if ! grep -qs "$MARK" ~/.gemini/GEMINI.md; then
    { echo; echo "$MARK"; cat ALL-IN-ONE.md; } >> ~/.gemini/GEMINI.md
  fi
  echo "✅ Gemini CLI: playbooks + rules in ~/.gemini/GEMINI.md"
fi
echo "Done. Restart your AI tool."
