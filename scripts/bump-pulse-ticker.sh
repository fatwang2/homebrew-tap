#!/bin/sh
# Points Casks/pulse-ticker.rb at the latest release on pulseticker.app.
# Prints the new version, or nothing when the cask is already current.
set -eu

cask="Casks/pulse-ticker.rb"
location=$(curl -fsSI https://www.pulseticker.app/download | tr -d '\r' | awk 'tolower($1)=="location:" {print $2}')
latest=$(printf '%s\n' "$location" | sed -n 's/.*[?&]version=v\{0,1\}\([0-9][0-9.]*\).*/\1/p')
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")

if [ -z "$latest" ]; then
  echo "Could not read the latest version from: $location" >&2
  exit 1
fi
[ "$latest" = "$current" ] && exit 0

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsSL -o "$tmp" "https://www.pulseticker.app/download?version=$latest"
sha=$(shasum -a 256 "$tmp" | cut -d' ' -f1)

sed -i.bak \
  -e "s/^  version \".*\"$/  version \"$latest\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" \
  "$cask"
rm -f "$cask.bak"
echo "$latest"
