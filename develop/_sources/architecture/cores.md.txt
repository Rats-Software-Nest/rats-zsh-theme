# Cores e formato

O prompt mantém o formato do aussiegeek: hora e `usuário@host:caminho` entre colchetes, informação do git e do ruby, e `$` na segunda linha. O negrito segue o original.

| Parte | Papel rats | Cor |
| --- | --- | --- |
| Colchetes | `erro` | `#FB4934` |
| Hora e `usuário@host:caminho` | `acento` | `#D79921` |
| Git | `sucesso` | `#B8BB26` |
| Ruby | `andamento` | `#FABD2F` |

As cores usam a sintaxe `%F{#RRGGBB}` do zsh, independente da paleta ANSI do terminal. Em terminais sem cor de 24 bits, o zsh aproxima as cores para a paleta disponível.

A paleta vem de `palette/rats-original-v1.toml`, cópia verificada do rats-theme. O teste `tests/check_colours.py` impede o uso de cores fora dela.
