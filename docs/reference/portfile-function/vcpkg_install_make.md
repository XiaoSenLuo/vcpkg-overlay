---
title: vcpkg_install_make | Microsoft Learn
description: Learn how to use vcpkg_install_make.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_make
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 30ca2712-86b6-7ca8-76c2-cceaea61b3d3
---

# vcpkg_install_make

Build and install a make project.

## Usage

```cmake
vcpkg_install_make(...)
```

## Parameters

See [`vcpkg_build_make()`](vcpkg_build_make).

## Notes

This command transparently forwards to [`vcpkg_build_make()`](vcpkg_build_make), adding `ENABLE_INSTALL`

## Examples

- [x264](https://github.com/Microsoft/vcpkg/blob/master/ports/x264/portfile.cmake)
- [tcl](https://github.com/Microsoft/vcpkg/blob/master/ports/tcl/portfile.cmake)
- [freexl](https://github.com/Microsoft/vcpkg/blob/master/ports/freexl/portfile.cmake)
- [libosip2](https://github.com/Microsoft/vcpkg/blob/master/ports/libosip2/portfile.cmake)

## Source

[scripts/cmake/vcpkg_install_make.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_make.cmake)
