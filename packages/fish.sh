#!/usr/bin/env bash

packages() {
  echo "fish fzf zoxide ripgrep eza fd bat lazygit lazydocker fnm"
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

  fish -c "source ~/.config/fish/config.fish"
}
