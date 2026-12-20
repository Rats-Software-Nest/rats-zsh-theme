# Contribuição

Trabalhe em um worktree com branch própria a partir de `develop` e abra um PR para `develop`.

Validação local:

```sh
python3 tests/check_colours.py
sh tests/check-theme.sh
python3 -m pip install -r docs/requirements.txt
sphinx-build -W --keep-going -b html docs docs/_build/html
```

O CI executa os mesmos testes, e o workflow de documentação publica a `develop` e as versões da `main` no GitHub Pages.
