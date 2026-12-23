#!/usr/bin/env bash

# Installs the latest GitHub release of a tool that apt lacks or ships too old.
# Files go in ~/.local/opt/<name>, with the binary linked into ~/.local/bin.
# Running it again upgrades the tool when there is a newer release.
#
#   asset:    release file name, {version} is replaced (without the leading v)
#   bin_path: path of the binary inside the archive
install_github_release() {
  local name="$1" repo="$2" asset="$3" bin_path="$4"
  local opt_dir="$HOME/.local/opt"
  local dest="$opt_dir/$name"
  local release tag digest tmp

  release="$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest")" || return 1
  tag="$(awk -F'"' '$2 == "tag_name" { print $4; exit }' <<<"$release")"
  asset="${asset//\{version\}/${tag#v}}"
  digest="$(awk -F'"' -v asset="$asset" '
    $2 == "name" { found = ($4 == asset) }
    $2 == "digest" && found { sub(/^sha256:/, "", $4); print $4; exit }
  ' <<<"$release")"

  if [ -z "$tag" ] || [ -z "$digest" ]; then
    echo "      - Could not find $asset in the latest $repo release" >&2
    return 1
  fi

  if [ "$(cat "$dest/.release" 2>/dev/null)" = "$tag" ]; then
    echo "      - Skipping $name ($tag already installed)"
  else
    mkdir -p "$opt_dir"
    tmp="$(mktemp -d "$opt_dir/.$name.XXXXXX")" || return 1

    if ! {
      curl -fsSL -o "$tmp/$asset" "https://github.com/$repo/releases/download/$tag/$asset" &&
        echo "$digest  $tmp/$asset" | sha256sum --check --quiet &&
        tar -xzf "$tmp/$asset" -C "$tmp" &&
        [ -x "$tmp/$bin_path" ]
    }; then
      rm -rf "$tmp"
      echo "      - Failed to install $name $tag" >&2
      return 1
    fi

    rm "$tmp/$asset"
    echo "$tag" >"$tmp/.release"
    rm -rf "$dest"
    mv "$tmp" "$dest"
    echo "      - Installed $name $tag"
  fi

  mkdir -p "$HOME/.local/bin"
  ln -sfn "$dest/$bin_path" "$HOME/.local/bin/$name"
}
