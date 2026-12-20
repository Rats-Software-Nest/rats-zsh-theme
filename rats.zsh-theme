# rats Original v1 para zsh/oh-my-zsh.
# Mesmo formato do tema aussiegeek do oh-my-zsh (MIT, (c) Robby Russell and
# contributors); somente as cores foram trocadas pela paleta rats Original v1.
# Requer terminal com cor de 24 bits.
# erro #FB4934 (colchetes) · acento #D79921 (hora, usuário, caminho)
# andamento #FABD2F (ruby) · sucesso #B8BB26 (git)
PROMPT="%{%B%F{#FB4934}%}[ %{%F{#D79921}%}%t %{%B%F{#FB4934}%}] %{%B%F{#FB4934}%} [ %{%F{#D79921}%}%n@%m:%~\$(git_prompt_info)%{%F{#FABD2F}%}\$(ruby_prompt_info)%{%B%F{#FB4934}%} ]%{%f%b%}
 $ "

# git theming
ZSH_THEME_GIT_PROMPT_PREFIX="%{%B%F{#B8BB26}%}("
ZSH_THEME_GIT_PROMPT_SUFFIX=")%{%f%b%}"
ZSH_THEME_GIT_PROMPT_CLEAN="✔"
ZSH_THEME_GIT_PROMPT_DIRTY="✗"
