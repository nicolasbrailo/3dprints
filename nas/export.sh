#!/bin/sh
# Export every printable part of nas.scad to stl/<part>.stl
set -e
cd "$(dirname "$0")"
mkdir -p stl
for p in bay psu_tray nuc_clip nuc_clip_back back_cover top_cover fit_test; do
    echo "$p"
    openscad -q -o "stl/$p.stl" -D "part=\"$p\"" nas.scad
done
