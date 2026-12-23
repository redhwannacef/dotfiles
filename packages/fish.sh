#!/usr/bin/env bash

packages() {
  local os="$1"
  local common="fish fzf zoxide ripgrep eza lazygit bat"

  case "$os" in
  # lazydocker and node come from mise
  debian) echo "$common fd-find kitty-terminfo" ;;
  *) echo "$common fd lazydocker fnm" ;;
  esac
}

config_dir() {
  echo "fish"
}

setup() {
  local config_dir="$1"
  local os="$2"
  local local_config_file="$config_dir/fish/config.local.fish"

  if [ ! -e "$local_config_file" ]; then
    touch "$local_config_file"
    echo "      - Created $local_config_file"
  fi

  if [[ "$os" == "debian" ]]; then
    # Debian renames these binaries to avoid clashes with other packages
    mkdir -p "$HOME/.local/bin"
    ln -sfn /usr/bin/fdfind "$HOME/.local/bin/fd"
    ln -sfn /usr/bin/batcat "$HOME/.local/bin/bat"

    local user
    user="$(id -un)"

    if [ "$(getent passwd "$user" | cut -d: -f7)" != "/usr/bin/fish" ]; then
      # sudo avoids chsh asking for a password, which breaks with curl | bash
      sudo chsh -s /usr/bin/fish "$user"
      echo "      - Set fish as the login shell"
    fi
  fi

  fish -c "source ~/.config/fish/config.fish"
}
