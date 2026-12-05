---
title: vcpkg_install_qmake | Microsoft Learn
description: Learn how to use vcpkg_install_qmake.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_qmake
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 9bfb5cfc-db1e-5904-21e2-eaaf28472d3d
---

# vcpkg_install_qmake

Build and install a qmake project.

## Usage

```cmake
vcpkg_install_qmake(...)
```

## Parameters

See [`vcpkg_build_qmake()`](vcpkg_build_qmake).

## Notes

This command transparently forwards to [`vcpkg_build_qmake()`](vcpkg_build_qmake).

Additionally, this command will copy produced .libs/.dlls/.as/.dylibs/.sos to the appropriate staging directories.

## Source

[scripts/cmake/vcpkg_install_qmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_qmake.cmake)
