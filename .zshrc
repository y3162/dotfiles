function set_prompt() {
    if [[ -n $CONDA_PREFIX ]]; then
        local env_name="%B%F{yellow}($(basename $CONDA_PREFIX))%f%b"
    else
        local env_name=""
    fi
    PROMPT="${env_name}%B%F{cyan}%~%f%b %# "
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd set_prompt

alias vscode="code"
alias cursor="open -a Cursor"
