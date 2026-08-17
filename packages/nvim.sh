#!/usr/bin/env bash

packages() {
  echo "nvim fzf lazygit lazydocker"
}

config_dir() {
  echo "nvim"
}

setup() {
  local config_dir="$1"
  local os="$2"

  if [[ "$os" != "arch" ]]; then
    return 0
  fi

  local theme_link="$config_dir/nvim/lua/plugins/theme.lua"
  local theme_target="$HOME/.local/state/omarchy/current/theme/neovim.lua"
  local relative_target

  relative_target="$(realpath -m --relative-to="$(dirname "$theme_link")" "$theme_target")"

  ln -sfn "$relative_target" "$theme_link"
  echo "      - Linked $theme_link -> $relative_target"
}
