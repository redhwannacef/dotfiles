#!/usr/bin/env bash

install_packages() {
  local packages=($1)
  local missing_packages=()

  for package in "${packages[@]}"; do
    if ! dpkg-query -W -f='${Status}' "$package" 2>/dev/null | grep -q "install ok installed"; then
      missing_packages+=("$package")
    fi
  done

  if [ ${#missing_packages[@]} -eq 0 ]; then
    return 0
  fi

  sudo apt-get update
  sudo apt-get install -y "${missing_packages[@]}"
}
