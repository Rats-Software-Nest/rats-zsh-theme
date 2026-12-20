#!/bin/sh
# Instala ou remove o tema rats no diretório custom do oh-my-zsh.
# Uso: sh install.sh [install|uninstall]
set -eu
custom="${ZSH_CUSTOM:-${ZSH:-$HOME/.oh-my-zsh}/custom}"
dest="$custom/themes/rats.zsh-theme"
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
case "${1:-install}" in
  install)
    mkdir -p "$custom/themes"
    if [ -e "$dest" ] && ! cmp -s "$here/rats.zsh-theme" "$dest"; then
      cp "$dest" "$dest.bak.$(date +%Y%m%d%H%M%S)"
    fi
    cp "$here/rats.zsh-theme" "$dest"
    echo "Tema instalado em $dest"
    echo 'Defina ZSH_THEME="rats" no ~/.zshrc e rode: exec zsh'
    ;;
  uninstall)
    rm -f "$dest"
    echo "Tema removido. Restaure ZSH_THEME no ~/.zshrc antes de abrir um novo shell."
    ;;
  *) echo "uso: sh install.sh [install|uninstall]" >&2; exit 2 ;;
esac
