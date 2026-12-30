#!/bin/bash
#
# Config initializer
#
# See also: https://dotfiles.github.io/tutorials/
#

set -eEu -o pipefail

# Run from the repository root under $HOME.
if [[ "$PWD" != "$HOME/"* || ! ./install.sh -ef "${BASH_SOURCE[0]}" ]]; then
    printf '%s\n' 'Run install.sh from the repository root under $HOME.' >&2
    exit 1
fi

# Repository path relative to $HOME. Keeping it relative makes every symlink
# below relative too, so the repo works wherever it lives under home
# (~/Config, ~/Config/Profiles/<name>, ...) without editing this script.
REPO_DIR=${PWD#"$HOME"/}

# Move to the home directory
cd "${HOME}"

# Replace existing symlinks, including dangling ones, but preserve real files.
symlink() {
    if [[ -L "$2" ]]; then
        rm "$2"
    elif [[ -e "$2" ]]; then
        printf 'Refusing to replace non-symlink: %s\n' "$2" >&2
        return 1
    fi
    ln -s "$1" "$2"
}

# Create symlinks
symlink "${REPO_DIR}/Terminal/.zshrc" .zshrc
symlink "${REPO_DIR}/Terminal/tmux.conf" .tmux.conf

symlink "${REPO_DIR}/Text/.vimrc" .vimrc
symlink "${REPO_DIR}/Text/.latexmkrc" .latexmkrc

symlink "${REPO_DIR}/Git/.gitconfig_global" .gitconfig_global
symlink "${REPO_DIR}/Git/.gitignore_global" .gitignore_global

mkdir -p .config/uv
symlink "../../${REPO_DIR}/Python/uv.toml" .config/uv/uv.toml
