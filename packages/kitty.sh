#!/usr/bin/env bash

packages() {
  echo ""
}

config_dir() {
  echo "kitty"
}

setup() {
  local config_dir="$1"
  local os="$2"

  if [[ "$os" != "arch" ]]; then
    return 0
  fi

  local kitty_conf="$config_dir/kitty/kitty.conf"

  sed -i 's|include \./tokyo-night\.conf|include ~/.local/state/omarchy/current/theme/kitty.conf|' "$kitty_conf"
  echo "      - Updated $kitty_conf to use the omarchy theme"
}
