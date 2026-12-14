#!/bin/zsh
# Run under zsh even when invoked with "bash setup.sh".
if [ -z "${ZSH_VERSION:-}" ]; then
    exec /bin/zsh "$0" "$@"
fi

set -eu

repo=${0:A:h}
config_dir="$HOME/.config"
zshrc="$HOME/.zshrc"

# Check for conflicts before making any changes.
for app in nvim wezterm; do
    target="$config_dir/$app"
    if [[ ! -d "$repo/$app" ]]; then
        print -u2 "Directory not found: $repo/$app"
        exit 1
    fi
    if [[ -e "$target" || -L "$target" ]] && ! [[ -L "$target" && "$target" -ef "$repo/$app" ]]; then
        print -u2 "Move $target aside and run setup again."
        exit 1
    fi
done

if [[ ! -f "$repo/.zshrc" ]]; then
    print -u2 "File not found: $repo/.zshrc"
    exit 1
fi
if [[ -L "$zshrc" || ( -e "$zshrc" && ! -f "$zshrc" ) || "$zshrc" -ef "$repo/.zshrc" ]]; then
    print -u2 "$zshrc must be a separate regular file."
    exit 1
fi

mkdir -p "$config_dir"
for app in nvim wezterm; do
    target="$config_dir/$app"
    if [[ ! -L "$target" ]]; then
        ln -s "$repo/$app" "$target"
        print -r -- "Created symlink: $target -> $repo/$app"
    fi
done

# Keep ~/.zshrc separate so installers can append to it without changing the repository.
source_line="source ${(q)repo}/.zshrc"
if [[ -f "$zshrc" ]]; then
    patterns=(-e "$source_line" -e "source \"$repo/.zshrc\"")
    if [[ "$repo" == "$HOME/"* ]]; then
        relative=${repo#"$HOME"/}
        patterns+=(-e "source \"\$HOME/$relative/.zshrc\"")
    fi
    if grep -Fxq "${patterns[@]}" "$zshrc"; then
        print "Shared zsh settings are already configured."
        exit 0
    elif (( $? != 1 )); then
        exit 1
    fi
fi

umask 077
{
    if [[ -s "$zshrc" ]]; then
        print
    fi
    print -r -- "$source_line"
} >> "$zshrc"
print -r -- "Added a line to $zshrc to load the shared zsh settings."
