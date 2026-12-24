#!/usr/bin/env bash

packages() {
  local common="fish fzf zoxide ripgrep eza fd bat lazygit lazydocker fnm"

  if command -v omarchy >/dev/null 2>&1; then
    echo "$common omarchy-fish"
  else
    echo "$common"
  fi
}

config_dir() {
  echo "fish"
}

setup() {
  local config_dir="$1"
  local local_config_file="$config_dir/fish/config.local.fish"

  if [ ! -e "$local_config_file" ]; then
    touch "$local_config_file"
    echo "      - Created $local_config_file"
  fi

  # Omarchy keeps bash as the login shell and starts fish from .bashrc
  if command -v omarchy-setup-fish >/dev/null 2>&1 &&
    ! grep -q "exec fish" "$HOME/.bashrc" 2>/dev/null; then
    omarchy-setup-fish
  fi

  fish -c "source ~/.config/fish/config.fish"
}
