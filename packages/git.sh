#!/usr/bin/env bash

packages() {
  echo "git"
}

config_dir() {
  echo "git"
}

setup() {
  local config_dir="$1"
  local user_config_file="$config_dir/git/user-config"

  if [ -e "$user_config_file" ]; then
    echo -e "      - Skipping git user configuration ($user_config_file already exists)"
    return 0
  fi

  # Read from the terminal, as stdin is the script itself with curl | bash
  # The ANSI escape codes are used to move the cursor up and clear the line so that it shows the entered value
  read -p "      - Enter your Git name (optional): " git_name </dev/tty
  echo -ne "\033[1A\033[2K\r      - Enter your Git name (optional): $git_name\n"
  read -p "      - Enter your Git email (optional): " git_email </dev/tty
  echo -ne "\033[1A\033[2K\r      - Enter your Git email (optional): $git_email\n"

  if [ -z "$git_name" ] && [ -z "$git_email" ]; then
    echo -e "      - Skipping git user configuration"
    return 0
  fi

  echo "[user]" >"$user_config_file"

  if [ -n "$git_name" ]; then
    echo "	name = $git_name" >>"$user_config_file"
  fi

  if [ -n "$git_email" ]; then
    echo "	email = $git_email" >>"$user_config_file"
  fi
}
