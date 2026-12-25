#!/bin/bash
# Run from inside the crosstool-NG folder
set -e

# Teach the Rust wrapper step about the Android host triplet
for f in $(grep -rlE 'map_triplet_to_rust *\(\)' scripts); do
  echo "Patching $f"
  perl -0pi -e 's/(map_triplet_to_rust\s*\(\)\s*\{[ \t]*\n)/$1    case "\$1" in aarch64*-linux-android*) echo aarch64-linux-android; return 0;; esac\n/' "$f"
  grep -A8 -E 'map_triplet_to_rust *\(\)' "$f"
  grep -q 'echo aarch64-linux-android; return' "$f"
done
