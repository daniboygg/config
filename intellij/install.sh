#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib.sh"

# Toolbox updates itself, so the user must own this folder
TOOLBOX_DIR="${HOME}/.local/share/JetBrains/Toolbox"

if [ ! -x "${TOOLBOX_DIR}/bin/jetbrains-toolbox" ]; then
    step "${YELLOW}" "JetBrains Toolbox not found, downloading..."
    mkdir -p "${TOOLBOX_DIR}"
    # This link always redirects to the latest version
    curl -fL --progress-bar "https://data.services.jetbrains.com/products/download?code=TBA&platform=linux" \
      | tar -xz -C "${TOOLBOX_DIR}" --strip-components=1
fi
