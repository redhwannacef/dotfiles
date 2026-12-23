#!/usr/bin/env bash

packages() {
  local os="$1"

  case "$os" in
  # apt's neovim is too old for LazyVim, setup installs the official release
  debian) echo "fzf lazygit build-essential curl unzip" ;;
  *) echo "nvim fzf lazygit lazydocker" ;;
  esac
}

config_dir() {
  echo "nvim"
}

setup() {
  local config_dir="$1"
  local os="$2"

  if [[ "$os" == "debian" ]]; then
    local arch
    arch="$(uname -m)"
    arch="${arch/aarch64/arm64}"
    install_github_release nvim neovim/neovim \
      "nvim-linux-$arch.tar.gz" "nvim-linux-$arch/bin/nvim"
  fi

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
