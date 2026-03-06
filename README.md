# Clipboard History Manager

Gerenciador de historico de clipboard para GNOME (X11) com Python + GTK3.

## Funcionalidades

- Monitora o clipboard em tempo real (texto e imagens)
- Popup com historico ao pressionar **Shift+Super+V**
- Popup abre na posicao do mouse
- Favoritar itens (ficam sempre no topo)
- Busca no historico
- Maximo de 50 registros (remove o mais antigo, preservando favoritos)
- Colar automatico ao selecionar um item
- Icone na bandeja do sistema (tray)
- Historico persistido em disco (~/.local/share/cliphistory/)
- Inicia automaticamente com o GNOME

## Dependencias

```bash
sudo apt install gir1.2-keybinder-3.0 gir1.2-appindicator3-0.1 xclip xdotool
```

## Instalacao

```bash
cp clipboard-history ~/.local/bin/
chmod +x ~/.local/bin/clipboard-history
cp clipboard-history.desktop ~/.config/autostart/
```

Inicie manualmente ou reinicie a sessao:

```bash
~/.local/bin/clipboard-history &
```

## Uso

| Acao | Como |
|------|------|
| Abrir popup | Shift+Super+V |
| Colar item | Clicar no item |
| Favoritar | Clicar na estrela |
| Remover item | Clicar no X |
| Buscar | Digitar no campo de busca |
| Fechar popup | Escape ou clicar fora |
