#!/bin/sh
# Valida a sintaxe do tema e o prompt renderizado em cores de 24 bits.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
zsh -n "$here/rats.zsh-theme"
TERM=xterm-256color zsh -f -c '
  setopt prompt_subst
  git_prompt_info() { print -n "${ZSH_THEME_GIT_PROMPT_PREFIX}develop${ZSH_THEME_GIT_PROMPT_CLEAN}${ZSH_THEME_GIT_PROMPT_SUFFIX}"; }
  ruby_prompt_info() { :; }
  source "$1"
  print -P "$PROMPT"
' zsh "$here/rats.zsh-theme" > "${TMPDIR:-/tmp}/rats-prompt.out"
out="${TMPDIR:-/tmp}/rats-prompt.out"
for rgb in '38;2;251;73;52' '38;2;215;153;33' '38;2;184;187;38'; do
  grep -q "$rgb" "$out" || { echo "cor $rgb ausente no prompt" >&2; exit 1; }
done
grep -q '(develop✔)' "$out" || { echo "git_prompt_info não aparece no prompt" >&2; exit 1; }
grep -q ' \$ ' "$out" || { echo "segunda linha do prompt ausente" >&2; exit 1; }
echo "prompt ok"
