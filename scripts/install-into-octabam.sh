#!/usr/bin/env bash
# Copy MASHUP's module, its patches to octabam and its remix into an octabam checkout.
#   scripts/install-into-octabam.sh /path/to/octabam
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
ob="${1:?usage: $0 /path/to/octabam}"
[ -f "$ob/tools/build/build_bus.py" ] || { echo "$ob is not an octabam checkout" >&2; exit 1; }
apply() {  # patch: applied once; a clash is reported, not forced
    if git -C "$ob" apply --check "$here/octabam/patches/$1.patch" 2>/dev/null; then
        git -C "$ob" apply "$here/octabam/patches/$1.patch" && echo "  patched: $1"
    else
        echo "  [!] $1.patch does not apply to this octabam checkout (made for octabam ad1523f2)" >&2; exit 1
    fi
}
mkdir -p "$ob/modules/mashup" "$ob/remixes/mashup-mocktron"
cp -R "$here/octabam/modules/mashup/." "$ob/modules/mashup/"
cp "$here/octabam/remixes/mashup-mocktron/"* "$ob/remixes/mashup-mocktron/"
# STEM REC's frame hook calls SHAMPLE's shp_frame and MASHUP's mu_frame when either is in the remix
# (the same patch in both repos: whichever is installed first applies it)
grep -q "#mu_frame" "$ob/modules/stems/stems.s" || apply stems-hooks
# USB: the frame transfer's state 7 sends MASHUP's block to core 0 every frame
grep -q "built in STEM REC's frame hook" "$ob/modules/usb/usbaudio_in.s" || apply usb-mashup
# USB: MAIN from MASHUP's copy (MAIN as the outputs have it)
grep -q "lea     mu_out" "$ob/modules/usb/usbaudio.s" || apply usb-mashup-out
echo "MASHUP installed. Build: (cd \"$ob\" && make image REMIX=mashup-mocktron BUILD=1 VERSION=MASHUP1)"
