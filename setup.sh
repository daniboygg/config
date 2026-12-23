#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/lib.sh"

OS="$(uname -s)"

step "${CYAN}" "Installing dependencies"
case "${OS}" in
    Linux*)
        sudo apt install -qq -y \
          stow \
          fzf \
          ripgrep \
          hyperfine \
          tmux \
          sqlitebrowser \
          unzip \
          gh \
          keyd \
          git-delta \
          neovim \
          ghostty \
          jq \
          docker.io \
          docker-compose-v2 \
          docker-buildx \
          mesa-utils \
          syncthing \
          passwordsafe

        # docker without sudo, needs a reboot
        sudo usermod -aG docker "${USER}"

        # Start syncthing at each login, as the current user.
        # Devices and folders are configured in the web UI: http://127.0.0.1:8384
        systemctl --user enable --now syncthing.service

        godot/install.sh 4.8
        intellij/install.sh

        # uv is not in apt. Do not let it edit .bashrc, which is a link to this repo.
        if ! command -v uv >/dev/null; then
            step "${YELLOW}" "uv not found, downloading..."
            curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh
        fi

        if command -v keyd.rvaiya >/dev/null; then
            sudo cp keyd/default.conf /etc/keyd/default.conf
            sudo systemctl enable --now keyd
            sudo keyd.rvaiya reload
        fi

        # bash completion for tmux
        sudo cp completions/tmux /etc/bash_completion.d/tmux
        ;;
    Darwin*)
        NONINTERACTIVE=1 brew install --quiet \
          stow \
          fzf \
          tree-sitter \
          tree-sitter-cli \
          neovim \
          ripgrep \
          hammerspoon \
          hyperfine \
          git-delta \
          lazygit \
          pnpm \
          rectangle \
          gh \
          jq \
          uv

        # Configuration for rectangle, it does not use regular xdg directory specification
        mkdir -p "${HOME}/Library/Application Support/Rectangle"
        cp rectangle/RectangleConfig.json "${HOME}/Library/Application Support/Rectangle/RectangleConfig.json"
        ;;
    *)
        echo "Unsupported OS: ${OS}"
        exit 1
        ;;
esac

step "${CYAN}" "Configuring dotfiles"

# Create these dirs first. If they do not exist, stow links the whole dir
# to this repo, and the private skills cannot be added next to it.
mkdir -p "${HOME}/.claude/skills"

# The OS creates a default .bashrc. Stow does not replace a real file,
# so delete it if it is not already the link to this repo.
BASHRC="${HOME}/.bashrc"
if [ -e "${BASHRC}" ] || [ -L "${BASHRC}" ]; then
    if [ "$(readlink -f "${BASHRC}")" != "${SCRIPT_DIR}/dotfiles/.bashrc" ]; then
        rm "${BASHRC}"
    fi
fi

# link dot files to proper paths
stow dotfiles -t "${HOME}/"

# useful scripts
stow scripts/ -t $HOME/.local/bin/

# install private config
if [ -f "config-sherpany/setup.sh" ]; then
    bash config-sherpany/setup.sh
fi

# install private config
if [ -f "config-personal/setup.sh" ]; then
    bash config-personal/setup.sh
fi

step "${GREEN}" "Done, let's go!"
