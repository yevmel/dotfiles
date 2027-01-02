autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' %b'

setopt PROMPT_SUBST
PROMPT="%F{${Prompt_Date}}%D{%d.%m.%Y %T}%f [%F{${Prompt_User}}%n%f at %F{${Prompt_Host}}%m%f] in [%F{${Prompt_Path}}%~%F{${Prompt_Git}}\${vcs_info_msg_0_}%f]
%F{${Prompt_Arrow}}→ %f"
