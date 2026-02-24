#!/bin/bash
# Creates file-level symlinks from Sources/Cxlslib/ to xlslib/src/
# Run from the repository root: bash scripts/create-symlinks.sh

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$REPO_ROOT/xlslib/src"
DST="$REPO_ROOT/Sources/Cxlslib"

# ── Helper ──────────────────────────────────────────────────────────
link() {
    local target="$1" link_path="$2"
    mkdir -p "$(dirname "$link_path")"
    ln -sfn "$target" "$link_path"
}

# Compute relative path from link location to target
relpath() {
    python3 -c "import os.path; print(os.path.relpath('$1', '$(dirname "$2")'))"
}

create_link() {
    local abs_target="$1" link_path="$2"
    local rel
    rel="$(relpath "$abs_target" "$link_path")"
    link "$rel" "$link_path"
}

# ── Public headers (include/) ──────────────────────────────────────
# include/xlslib.h is a hand-written shim (not a symlink).
# It #includes standard C headers then the real xlslib.h via relative path.
# No symlinks needed under include/.

# ── Source symlinks (src/) ─────────────────────────────────────────

# xlslib.h at src/ level — cbridge.cpp does #include "xlslib.h"
create_link "$SRC/xlslib.h" "$DST/src/xlslib.h"

# common/ — skip xlconfig.h.cmake, xlconfig.h.in (not needed),
#            and overnew.cpp (dead code wrapped in #if 0)
COMMON_FILES=(
    overnew.h
    stringtok.h
    systype.h
    timespan.h
    xls_poppack.h
    xls_pshpack1.h
    xls_pshpack2.h
    xls_pshpack4.h
    xlstypes.h
    xlsys.h
)
for f in "${COMMON_FILES[@]}"; do
    create_link "$SRC/common/$f" "$DST/src/common/$f"
done

# oledoc/ — all files
for f in "$SRC"/oledoc/*.{cpp,h}; do
    name="$(basename "$f")"
    create_link "$f" "$DST/src/oledoc/$name"
done

# xlslib/ — all .cpp and .h files (skip .txt)
for f in "$SRC"/xlslib/*.cpp "$SRC"/xlslib/*.h; do
    name="$(basename "$f")"
    create_link "$f" "$DST/src/xlslib/$name"
done

# ── Summary ────────────────────────────────────────────────────────
echo "Symlinks created:"
find "$DST" -type l | wc -l | xargs echo "  total:"
echo "Done."
