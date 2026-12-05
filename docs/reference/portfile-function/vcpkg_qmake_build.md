---
title: vcpkg_qmake_build | Microsoft Learn
description: Use vcpkg_qmake_build to build a QMake project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_qmake_build
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 83c1f18a-1ce5-a66c-d189-2769d3c12c88
---

# vcpkg_qmake_build

*Added in `vcpkg-qmake` version `2022-11-16`*.

Build a qmake-based project, previously configured using [vcpkg_qmake_configure](vcpkg_qmake_configure).

```cmake
vcpkg_qmake_build(
    [SKIP_MAKEFILES]
    [BUILD_LOGNAME arg1]
    [TARGETS arg1 [arg2 ...]]
    [RELEASE_TARGETS arg1 [arg2 ...]]
    [DEBUG_TARGETS arg1 [arg2 ...]]
)
```

To use this function, you must depend on the helper port `vcpkg-qmake`:

```json
"dependencies": [
  {
    "name": "vcpkg-qmake",
    "host": true
  }
]
```

### SKIP\_MAKEFILES

Skip Makefile fixup to redirect *installed* references to *packages*.

### BUILD\_LOGNAME

Configuration independent prefix for the build log files.

Defaults to `build`.

### TARGETS, RELEASE_TARGETS, DEBUG_TARGETS

Targets to build for a certain configuration.

## Examples

[Search microsoft/vcpkg for Examples](https://github.com/microsoft/vcpkg/search?q=vcpkg_cmake_build+path%3A%2Fports)

## Source

[ports/vcpkg-qmake/vcpkg_qmake_build.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-qmake/vcpkg_qmake_build.cmake)
