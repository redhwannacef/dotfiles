#!/usr/bin/env bash

link_config() {
  local src_dir="$1"
  local dest_dir="$2"
  local name="$3"

  if [ -z "$name" ]; then
    echo "      - Nothing to link"
    return 0
  fi

  local src="$src_dir/$name"
  local dest="$dest_dir/$name"

  if [ -e "$dest" ]; then
    echo "      - Skipping $dest (already exists)"
  else
    ln -s "$src" "$dest"
    echo "      - Linked $dest -> $src"
  fi
}
