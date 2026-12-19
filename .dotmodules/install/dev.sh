# install claude code
curl -fsSL https://claude.ai/install.sh | bash

# install uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# install gh cli
bash ~/.dotmodules/inventory/gh.sh

# install codex
curl -fsSL https://chatgpt.com/codex/install.sh | CODEX_NON_INTERACTIVE=1 sh

curl -fsSL https://code.kimi.com/kimi-code/install.sh | KIMI_INSTALL_DIR="$HOME/.local" bash
