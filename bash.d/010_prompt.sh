#!/usr/bin/env bash

PS1="${Prompt_Date}\\D{%d.%m.%Y %T}${Color_Off} [${Prompt_User}\\u${Color_Off} at ${Prompt_Host}\\h${Color_Off}] in [${Prompt_Path}\\w${Prompt_Git}\$(__git_ps1 ' %s')${Color_Off}] \n${Prompt_Arrow}→ ${Color_Off}"
