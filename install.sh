#!/bin/bash

set -e

# Carpeta donde está este script
APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Archivos de la aplicación
HTML_FILE="$APP_DIR/rewardflow.html"
ICON_FILE="$APP_DIR/reward-flow-cafe.svg"

# Comprobar que existen
if [ ! -f "$HTML_FILE" ]; then
    echo "Error: no se encuentra rewardflow.html"
    exit 1
fi

if [ ! -f "$ICON_FILE" ]; then
    echo "Error: no se encuentra reward-flow-cafe.svg"
    exit 1
fi

# Crear carpeta de aplicaciones del usuario
mkdir -p "$HOME/.local/share/applications"

# Crear el .desktop
cat > "$HOME/.local/share/applications/rewardflow.desktop" <<EOF
[Desktop Entry]
Name=RewardFlow
Comment=RewardFlow
Exec=xdg-open "$HTML_FILE"
Icon=$ICON_FILE
Terminal=false
Type=Application
Categories=Utility;
EOF

# Dar permisos
chmod +x "$HOME/.local/share/applications/rewardflow.desktop"
# Crear acceso directo en el Escritorio
DESKTOP_DIR="$HOME/Escritorio"

if [ ! -d "$DESKTOP_DIR" ]; then
    DESKTOP_DIR="$HOME/Desktop"
fi

cp "$HOME/.local/share/applications/rewardflow.desktop" "$DESKTOP_DIR/RewardFlow.desktop"
chmod +x "$DESKTOP_DIR/RewardFlow.desktop"
# Actualizar la base de datos
if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
fi

echo ""
echo "✓ RewardFlow instalado correctamente."
echo "✓ Puedes encontrarlo en el menú de aplicaciones."
