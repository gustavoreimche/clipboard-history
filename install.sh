#!/bin/bash
set -e

echo "Instalando Clipboard History Manager..."

# Dependencias
echo "Instalando dependencias..."
sudo apt install -y gir1.2-appindicator3-0.1 xclip xdotool

# Copiar script
mkdir -p ~/.local/bin
cp clipboard-history ~/.local/bin/clipboard-history
chmod +x ~/.local/bin/clipboard-history

# Autostart
mkdir -p ~/.config/autostart
sed "s|Exec=.*|Exec=$HOME/.local/bin/clipboard-history|" clipboard-history.desktop > ~/.config/autostart/clipboard-history.desktop

# Criar diretorio de dados
mkdir -p ~/.local/share/cliphistory/images

# Matar instancia anterior se existir
if [ -f ~/.local/share/cliphistory/clipboard-history.pid ]; then
    kill "$(cat ~/.local/share/cliphistory/clipboard-history.pid)" 2>/dev/null || true
    sleep 0.3
fi

# Iniciar
nohup ~/.local/bin/clipboard-history > /dev/null 2>&1 &
disown

echo "Instalado! Use Shift+Super+V para abrir o historico."
