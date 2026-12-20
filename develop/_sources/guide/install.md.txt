# Instalação

Requisitos: zsh 5.7 ou posterior, [oh-my-zsh](https://ohmyz.sh/) e um terminal com cor de 24 bits.

```sh
git clone https://github.com/Rats-Software-Nest/rats-zsh-theme.git
cd rats-zsh-theme
sh install.sh
```

O script copia `rats.zsh-theme` para `$ZSH_CUSTOM/themes` (por padrão, `~/.oh-my-zsh/custom/themes`). Se já houver um arquivo diferente com o mesmo nome, ele guarda uma cópia `.bak` antes.

Ative o tema no `~/.zshrc`:

```sh
ZSH_THEME="rats"
```

Recarregue com `exec zsh`.

## Remoção

Restaure o valor anterior de `ZSH_THEME` no `~/.zshrc` e rode `sh install.sh uninstall`.

## Configuração do terminal

O tema não altera as cores do terminal. Para o visual completo, use o fundo `#28211C`, o texto `#EBDBB2` e a fonte Monaspice Xe Nerd Font Mono.
