---
title: vcpkg_install_meson | Microsoft Learn
description: Learn how to use vcpkg_install_meson.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_meson
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 019dc325-4b7a-455f-2de4-fd349b14063f
---

# vcpkg_install_meson

Builds a meson project previously configured with `vcpkg_configure_meson()`.

## Usage

```cmake
vcpkg_install_meson([ADD_BIN_TO_PATH])
```

## Parameters

### ADD\_BIN\_TO\_PATH

Adds the appropriate Release and Debug `bin\` directories to the path during the build such that executables can run against the in-tree DLLs.

## Examples

- [fribidi](https://github.com/Microsoft/vcpkg/blob/master/ports/fribidi/portfile.cmake)
- [libepoxy](https://github.com/Microsoft/vcpkg/blob/master/ports/libepoxy/portfile.cmake)

## Source

[scripts/cmake/vcpkg_install_meson.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_meson.cmake)
