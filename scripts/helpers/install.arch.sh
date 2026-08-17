#!/usr/bin/env bash

install_packages() {
  local packages=($1)

  if [ ${#packages[@]} -eq 0 ]; then
    return 0
  fi

  sudo pacman -S --noconfirm --needed "${packages[@]}"
}
