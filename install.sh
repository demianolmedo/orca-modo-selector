#!/bin/bash
# Instalador del AgentesNexo Modo Selector para Orca — https://agentesnexo.com
# Copia los wrappers a ~/.orca-modo-selector y genera el plugin con TUS rutas locales.
# No toca nada mas de tu sistema. Desinstalar: rm -rf ~/.orca-modo-selector
set -euo pipefail
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.orca-modo-selector"

command -v claude >/dev/null 2>&1 || { echo "Falta Claude Code: instala 'claude' primero (https://claude.com/claude-code)"; exit 1; }
command -v git >/dev/null 2>&1 || { echo "Falta git"; exit 1; }

mkdir -p "$DEST/bin" "$DEST/plugin/agents"
cp "$SRC_DIR/wrapper/claude-ecosistema.sh" "$DEST/bin/"
cp "$SRC_DIR/wrapper/claude-rapido.sh" "$DEST/bin/"
chmod 755 "$DEST/bin/"*.sh
cp "$SRC_DIR/plugin-template/orca-plugin.json" "$DEST/plugin/"
for A in claude-ecosistema claude-rapido; do
  sed "s|__INSTALL_DIR__|$DEST|g" "$SRC_DIR/plugin-template/agents/$A.json" > "$DEST/plugin/agents/$A.json"
done

echo ""
echo "Instalado en: $DEST"
echo ""
echo "ULTIMO PASO (en la app Orca):"
echo "  Settings -> Plugins -> Install -> pestana 'Local folder' -> pega esta ruta:"
echo ""
echo "  $DEST/plugin"
echo ""
echo "Al crear un worktree veras 'Claude Ecosistema' y 'Claude Rapido' en el selector."
