#!/usr/bin/env bash
# Instala los agentes fiscal-mx y legal-mx en Claude Code.
# Asume que este repo está clonado en ~/.fiscal-legal-mx (ver README).
set -euo pipefail

REPO_DIR="$HOME/.fiscal-legal-mx"
AGENTS_DIR="$HOME/.claude/agents"

if [ ! -d "$REPO_DIR/agents" ]; then
  echo "✗ No encuentro $REPO_DIR/agents"
  echo "  Clona primero:  git clone https://github.com/rtanus/fiscal-legal-mx.git ~/.fiscal-legal-mx"
  exit 1
fi

mkdir -p "$AGENTS_DIR"
cp "$REPO_DIR/agents/"*.md "$AGENTS_DIR/"

echo "✓ Instalados en $AGENTS_DIR :"
echo "    - fiscal-mx"
echo "    - legal-mx"
echo "Reinicia Claude Code y pregúntales algo fiscal/legal de México."
