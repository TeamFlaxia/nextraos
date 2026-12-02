#!/usr/bin/env bash
# NextraOS — build nextra.erofs.
#
# NextraOS is a Flaxia sub-service, separate from Flaxia / Flaxia Studio.
# Built on unkernel (TeamFlaxia/unkernel, library, MIT SDK + GPL-2.0 kernel),
# NOT part of unkernel. Stages `distro/` as unkernel guest/distro/nextra and
# runs unkernel's guest build inside an unkernel checkout.
#
#   UNKERNEL_DIR=path/to/unkernel  ./build.sh    (or set UNKERNEL_REPO/UNKERNEL_REF)
# Output: nextra.erofs (+ nextra.ext4), distros.json
set -euo pipefail

UNKERNEL_REPO="${UNKERNEL_REPO:-https://github.com/TeamFlaxia/unkernel}"
UNKERNEL_REF="${UNKERNEL_REF:-v0.3.0-flaxia.1}"
UNKERNEL_DIR="${UNKERNEL_DIR:-}"
here="$(cd "$(dirname "$0")" && pwd)"

if [ -z "$UNKERNEL_DIR" ]; then
	UNKERNEL_DIR="$here/.unkernel"
	if [ ! -d "$UNKERNEL_DIR" ]; then
		git clone --depth 1 --branch "$UNKERNEL_REF" "$UNKERNEL_REPO" "$UNKERNEL_DIR"
	fi
fi

# variant: cli (default) or chrome
variant="${1:-}"; [ "$variant" = "--variant" ] && variant="${2:-chrome}"
case "$variant" in
  chrome) name="nextra-chrome"; src="distro-chrome";;
  *) name="nextra"; src="distro"; variant=cli;;
esac

# stage our distro
rm -rf "$UNKERNEL_DIR/guest/distro/$name"
cp -r "$here/$src" "$UNKERNEL_DIR/guest/distro/$name"

cd "$UNKERNEL_DIR"
( command -v pnpm >/dev/null && pnpm install --ignore-scripts || true )
bash kernel/build.sh base
bash guest/build.sh distro "$name"

out="$UNKERNEL_DIR/vendor/build/distro"
cp "$out/$name.erofs" "$here/$name.erofs"
[ -f "$out/$name.ext4" ] && cp "$out/$name.ext4" "$here/$name.ext4" || true
[ -f "$out/distros.json" ] && cp "$out/distros.json" "$here/distros.json" || true
echo "NextraOS built: $here/$name.erofs"
