// Shim header — provides C standard types required by the xlslib C API,
// then includes the real xlslib.h (which doesn't include them itself).

#ifndef CXLSLIB_SHIM_H
#define CXLSLIB_SHIM_H

#include <stddef.h>
#include <stdint.h>
#include <stdbool.h>
#include <wchar.h>

#include "../../../xlslib/src/xlslib.h"

#endif
