---
title: vcpkg_install_cmake | Microsoft Learn
description: Learn how to use vcpkg_install_cmake.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_cmake
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 033097e1-d5a1-5661-60b7-4835c16ba76e
---

# vcpkg_install_cmake

Warning

This function has been deprecated in favor of [`vcpkg_cmake_install`](vcpkg_cmake_install) from the vcpkg-cmake port.

Build and install a cmake project.

## Usage

```cmake
vcpkg_install_cmake(...)
```

## Parameters

See [`vcpkg_build_cmake()`](vcpkg_build_cmake).

## Notes

This command transparently forwards to [`vcpkg_build_cmake()`](vcpkg_build_cmake), adding a `TARGET install` parameter.

## Source

[scripts/cmake/vcpkg_install_cmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_cmake.cmake)
