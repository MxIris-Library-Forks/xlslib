# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

xlslib is a multiplatform C/C++ library for dynamic generation of MS Excel .xls files (BIFF8 format). It produces multi-sheet workbooks directly openable by MS Excel. Licensed under BSD 2-Clause. Version 2.5.0.

## Build Commands

### Swift Package Manager (primary)
```bash
swift build                        # build all targets
swift build --target Cxlslib      # build C++ library only
swift build --target XLSWriter    # build Swift wrapper
swift test                         # run all tests
```

After cloning, regenerate symlinks from `Sources/Cxlslib/src/` to `xlslib/src/`:
```bash
bash scripts/create-symlinks.sh
```

### CMake (cross-platform C/C++ only)
```bash
cd xlslib
mkdir build && cd build
cmake ..
make
```

### Autotools
```bash
cd xlslib
./configure
make
make check    # run tests
make install
```

### Useful configure options
- `--enable-debug` — debug build
- `--enable-gcov` — code coverage
- `--enable-profiling` — gprof support
- `--disable-assertions` — disable runtime assertions
- `--with-iconv[=DIR]` — enable iconv text conversion

### Build the test program (CMake)
```bash
cd xlslib/build
make testCPP
```

The test target is excluded from the default `all` build (`EXCLUDE_FROM_ALL`). The test executable links against `libxls` (static).

## Architecture

All library source lives under `xlslib/src/`. The codebase has three layers:

### 1. `xlslib/` — Core Excel generation (namespace `xlslib_core`)
The heart of the library. Key classes:
- **`workbook`** (`workbook.cpp/h`) — top-level entry point; manages sheets, fonts, formats, and serialization
- **`worksheet` / `CDataStorage`** (`sheetrec.cpp/h`, `datast.cpp/h`) — sheet-level record management and cell storage
- **`cell_t`** (`cell.cpp/h`) — base cell abstraction; specialized by `blank`, `boolean`, `number`, `label`, `err`, `formula_cell`
- **`CExtFormat`** (`extformat.cpp/h`) — extended formatting (fonts, borders, fills, alignment)
- **`formula_t`** (`formula.cpp/h`) — formula construction via RPN stack; `formula_expr.cpp` handles expression nodes, `formula_estimate.cpp` handles result estimation
- **`CRecord` / `CUnit`** (`record.cpp/h`, `unit.cpp/h`) — low-level BIFF record primitives

Serialization uses a state machine pattern (`WorkbookDumpState_t`, `SheetRecordDumpState_t`) to write records sequentially.

### 2. `oledoc/` — OLE2 compound document format
Handles the binary container format that wraps BIFF data:
- **`COleDoc`** (`oledoc.cpp/h`) — OLE document management
- **`COleFileSystem`** (`olefs.cpp/h`) — FAT-based virtual file system
- **`CBinFile`** (`binfile.cpp/h`) — raw binary I/O

### 3. `common/` — Platform abstraction
- `xlsys.h` — system-dependent includes and defines
- `xlstypes.h` — portable type definitions (unsigned8_t, unsigned16_t, etc.)
- `xlconfig.h` / `xlconfig.h.cmake` — build-time feature detection
- `xls_pshpack*.h` / `xls_poppack.h` — struct packing pragmas

### C Bridge
`cbridge.cpp/h` provides a flat C API (`xlsNewWorkbook()`, `xlsWorksheetLabel()`, etc.) wrapping the C++ classes. The public header `xlslib/src/xlslib.h` serves both C and C++ consumers via `#ifdef __cplusplus`.

## Key Files

| File | Purpose |
|------|---------|
| `xlslib/src/xlslib.h` | Public API header (C and C++ interfaces) |
| `xlslib/CMakeLists.txt` | CMake build definition |
| `xlslib/configure.ac` | Autotools configuration |
| `xlslib/src/Makefile.am` | Automake source list |
| `xlslib/targets/test/mainCPP.cpp` | Comprehensive C++ usage examples |
| `xlslib/targets/test/mainC.c` | C API usage examples |

## Swift Package (SPM)

The repo is also a Swift Package with two library products:

- **`Cxlslib`** — C++ static library compiled from `xlslib/src/` via file-level symlinks in `Sources/Cxlslib/src/`. Public header is a shim at `Sources/Cxlslib/include/xlslib.h` that includes standard C headers (`<stddef.h>`, `<stdbool.h>`, `<wchar.h>`) before the real `xlslib.h` (the original header doesn't include these, causing errors in clang module compilation). Platform config macros (`HAVE_STDINT_H`, etc.) are defined in `Package.swift` cSettings/cxxSettings; a minimal `xlconfig.h` at `Sources/Cxlslib/src/common/xlconfig.h` satisfies the `#include "xlconfig.h"` in `xlsys.h`.

- **`XLSWriter`** — Swift wrapper layer using `~Copyable` ownership:
  - `Workbook` (`~Copyable`, owns C handle, has `deinit`)
  - `Sheet` (`~Copyable`, non-owning pointer, no `deinit`)
  - `Cell`, `Font`, `Format`, `ExtendedFormat` (regular structs, non-owning pointers)
  - C enum types (`property_t`, `color_name_t`, `halign_option_t`, etc.) are re-exported from `Cxlslib` and usable directly.

## Notes

- The output library is named `libxls` (not `libxlslib`)
- BIFF8 format supports up to 256 columns x 64000 rows
- On macOS Snow Leopard: configure may hang under bash; use `ksh ./configure` as workaround
- MSVC build files exist under `xlslib/build/msvc2005/` through `msvc2019/`
- `overnew.cpp` is entirely dead code (`#if 0`); excluded from symlinks by the script
