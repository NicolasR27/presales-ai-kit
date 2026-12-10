#!/bin/bash
# Installs the presales skills for Claude Code and/or Gemini CLI.
cd "$(dirname "$0")"
if command -v claude >/dev/null || [ -d ~/.claude ]; then
  mkdir -p ~/.claude/skills && cp -R skills/* ~/.claude/skills/
  echo "✅ Installed for Claude Code (~/.claude/skills)"
fi
if command -v gemini >/dev/null || [ -d ~/.gemini ]; then
  mkdir -p ~/.gemini && cat ALL-IN-ONE.md >> ~/.gemini/GEMINI.md
  echo "✅ Installed for Gemini CLI (~/.gemini/GEMINI.md)"
fi
echo "Done. Restart your AI tool."
