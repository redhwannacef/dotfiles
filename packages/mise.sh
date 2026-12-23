#!/usr/bin/env bash

packages() {
  local os="$1"

  # extrepo adds the mise repository, setup then installs mise from it
  if [[ "$os" == "debian" ]]; then
    echo "extrepo"
  fi
}

config_dir() {
  local os="$1"

  if [[ "$os" == "debian" ]]; then
    echo "mise"
  fi
}

setup() {
  local config_dir="$1"
  local os="$2"

  if [[ "$os" != "debian" ]]; then
    return 0
  fi

  if ! command -v mise >/dev/null 2>&1; then
    sudo extrepo enable mise
    install_packages "mise"
  fi

  mise install --yes
}
