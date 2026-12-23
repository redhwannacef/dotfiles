#!/usr/bin/env bash

packages() {
  local os="$1"

  case "$os" in
  debian) echo "docker.io docker-cli docker-compose docker-buildx" ;;
  arch) echo "docker docker-compose docker-buildx" ;;
  # Keep whichever app already provides docker
  macos) command -v docker >/dev/null 2>&1 || echo "docker-desktop" ;;
  esac
}

config_dir() {
  echo ""
}

setup() {
  local os="$2"
  local user
  user="$(id -un)"

  if [[ "$os" == "macos" ]] || id -nG "$user" | tr ' ' '\n' | grep -qx docker; then
    return 0
  fi

  sudo usermod -aG docker "$user"
  echo "      - Added $user to the docker group (log in again to use it)"
}
