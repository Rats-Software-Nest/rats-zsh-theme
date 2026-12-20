# rats Original para zsh

Tema de prompt para zsh com [oh-my-zsh](https://ohmyz.sh/), no mesmo formato do tema aussiegeek, com as cores da paleta rats Original v1.

```text
[ 12:03PM ]  [ usuario@host:~/projeto(develop✔) ]
 $
```

| Parte | Papel rats | Cor |
| --- | --- | --- |
| Colchetes | `erro` | `#FB4934` |
| Hora, `usuário@host:caminho` | `acento` | `#D79921` |
| Git | `sucesso` | `#B8BB26` |
| Ruby | `andamento` | `#FABD2F` |

## Instalação

Requer zsh 5.7 ou posterior, oh-my-zsh e um terminal com cor de 24 bits (GNOME Terminal, Kitty, Alacritty, WezTerm e outros).

```sh
git clone https://github.com/Rats-Software-Nest/rats-zsh-theme.git
cd rats-zsh-theme
sh install.sh
```

Depois, defina `ZSH_THEME="rats"` no `~/.zshrc` e rode `exec zsh`. Para remover, restaure o tema anterior no `~/.zshrc` e rode `sh install.sh uninstall`.

Para combinar com o terminal, use a fonte Monaspice Xe Nerd Font Mono e o fundo `#28211C` da paleta.

## Desenvolvimento

```sh
python3 tests/check_colours.py
sh tests/check-theme.sh
sphinx-build -W --keep-going -b html docs docs/_build/html
```

Consulte a [documentação](docs/index.md) e as [licenças e procedência](LICENSES.md).
