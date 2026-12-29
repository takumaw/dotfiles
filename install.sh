#!/bin/bash
#
# Config initializer
#
# See also: https://dotfiles.github.io/tutorials/
#

set -eEu -o pipefail

# Repository path relative to $HOME. Keeping it relative makes every symlink
# below relative too, so the repo works wherever it lives under home
# (~/Config, ~/Config/Profiles/<name>, ...) without editing this script.
REPO_DIR=${PWD#"$HOME"/}

# Move to the home directory
cd "${HOME}"

# Replace any existing target before linking. The -L test also catches a
# dangling symlink, which -e alone would miss, so re-running is always safe.
symlink() {
    [[ -e "$2" || -L "$2" ]] && rm "$2"
    ln -s "$1" "$2"
}

# Create symlinks
symlink "${REPO_DIR}/Editor/tmux.conf" .tmux.conf
symlink "${REPO_DIR}/Editor/.vimrc" .vimrc
symlink "${REPO_DIR}/Editor/.latexmkrc" .latexmkrc

symlink "${REPO_DIR}/Git/.gitconfig" .gitconfig
symlink "${REPO_DIR}/Git/.gitignore_global" .gitignore_global

symlink "${REPO_DIR}/Shell/.zshrc" .zshrc

mkdir -p .config/uv
symlink "../../${REPO_DIR}/Python/uv.toml" .config/uv/uv.toml

# ~/.ssh itself stays a real local directory: sshd (with StrictModes and,
# on macOS, TCC) must be able to read authorized_keys without following a
# symlink into a synced folder, and known_hosts is machine-local state.
# Only the shared files (config and keys) are linked in, one by one.
mkdir -p .ssh
chmod 700 .ssh
for f in "${REPO_DIR}"/SSH/*; do
    [[ -f "$f" ]] || continue
    case "$(basename "$f")" in
        .gitignore|authorized_keys|known_hosts|known_hosts.old) continue ;;
    esac
    symlink "../$f" ".ssh/$(basename "$f")"
    chmod 600 "$f"
done

if [[ -d .claude ]]; then
    symlink "../${REPO_DIR}/Agents/AGENTS.md" .claude/CLAUDE.md

    # Link each skill individually instead of the whole directory, so that
    # profile repos (Profiles/<name>) can add their own skills next to these.
    # Keeping ~/.claude/skills a real directory also keeps skills synced from
    # claude.ai out of this repository.
    [[ -L .claude/skills ]] && rm .claude/skills
    mkdir -p .claude/skills
    for s in "${REPO_DIR}"/Agents/skills/*/; do
        [[ -f "${s}SKILL.md" ]] || continue
        symlink "../../${s%/}" ".claude/skills/$(basename "$s")"
    done
    # Drop links to skills that no longer exist.
    find .claude/skills -maxdepth 1 -xtype l -delete
fi

if [[ -d .gemini ]]; then
    mkdir -p .gemini/config
    symlink "../../${REPO_DIR}/Agents/AGENTS.md" .gemini/config/AGENTS.md
    symlink "../../${REPO_DIR}/Agents/skills" .gemini/config/skills
fi
