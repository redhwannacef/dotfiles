#!/usr/bin/env bash

packages() {
  echo ""
}

config_dir() {
  local os="$1"

  if [[ "$os" != "macos" ]]; then
    return 0
  fi

  echo "aerospace"
}
