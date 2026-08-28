#!/bin/bash
# Modo RAPIDO — Claude puro sobre el repo (AgentesNexo). MIT.
# Para tareas autocontenidas donde el repositorio es todo el contexto.
# --strict-mcp-config: arranque limpio, sin cargar MCPs/plugins del perfil.
CLAUDE_BIN="$(command -v claude)"
[ -z "$CLAUDE_BIN" ] && { echo "ERROR: Claude Code no esta instalado"; exit 1; }
exec "$CLAUDE_BIN" --strict-mcp-config "$@"
