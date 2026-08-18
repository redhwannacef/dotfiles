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

  local plugins_dir="$config_dir/nvim/lua/plugins"
  local theme_link="$plugins_dir/theme.lua"
  local theme_target

  if [[ "$os" == "arch" ]]; then
    theme_target="$HOME/.local/state/omarchy/current/theme/neovim.lua"
  else
    theme_target="theme.default.lua"
  fi

  ln -sfn "$theme_target" "$theme_link"
  echo "      - Linked $theme_link -> $theme_target"
}
