#!/usr/bin/env bash

packages() {
  echo "kitty"
}

config_dir() {
  echo "kitty"
}

setup() {
  local config_dir="$1"
  local os="$2"

  local kitty_dir="$config_dir/kitty"
  local theme_link="$kitty_dir/theme.conf"
  local theme_target

  if [[ "$os" == "arch" ]]; then
    theme_target="$HOME/.local/state/omarchy/current/theme/kitty.conf"
  else
    theme_target="./tokyo-night.conf"
  fi

  ln -sfn "$theme_target" "$theme_link"
  echo "      - Linked $theme_link -> $theme_target"
}
