export CLICOLOR=1

# Sets TERM_BACKGROUND from the terminal's reply to an OSC 11 query
_query_term_background() {
    [[ -t 0 && -t 1 && $TERM != dumb ]] || return 1
    local saved char reply
    saved=$(stty -g) || return 1
    # Keep the reply from being echoed
    stty -echo -icanon
    printf '\e]11;?\a' > /dev/tty
    # Reply ends with BEL or ESC \ depending on the terminal
    while read -t 0.2 -k 1 char; do
        reply+=$char
        [[ $char == $'\a' || $char == '\' ]] && break
    done
    stty "$saved"

    [[ $reply =~ 'rgba?:([0-9a-fA-F]{2})[0-9a-fA-F]*/([0-9a-fA-F]{2})[0-9a-fA-F]*/([0-9a-fA-F]{2})' ]] || return 1
    # Perceived brightness, 0-255
    if (( (299 * 16#$match[1] + 587 * 16#$match[2] + 114 * 16#$match[3]) / 1000 > 127 )); then
        TERM_BACKGROUND=light
    else
        TERM_BACKGROUND=dark
    fi
}

# Priority: TERM_BACKGROUND override > terminal query > COLORFGBG > dark
# Not exported, so terminals launched from this shell detect their own
if [[ -z $TERM_BACKGROUND ]]; then
    if _query_term_background; then
        :
    elif [[ ${COLORFGBG##*;} == <7-15> ]]; then
        TERM_BACKGROUND=light
    else
        TERM_BACKGROUND=dark
    fi
fi

# Adaptive prompt colors for zsh
# Uses 256-color palette numbers for precise control
if [ "$TERM_BACKGROUND" = "light" ]; then
    # Darker, more saturated colors for light backgrounds
    Prompt_Date="160"    # Dark red
    Prompt_User="22"     # Dark green
    Prompt_Host="25"     # Dark blue
    Prompt_Path="126"    # Purple
    Prompt_Git="130"     # Dark orange
    Prompt_Arrow="238"   # Dark gray
else
    # Brighter colors for dark backgrounds
    Prompt_Date="196"    # Bright red
    Prompt_User="46"     # Bright green
    Prompt_Host="33"     # Bright blue
    Prompt_Path="51"     # Bright cyan
    Prompt_Git="226"     # Bright yellow
    Prompt_Arrow="255"   # White
fi
