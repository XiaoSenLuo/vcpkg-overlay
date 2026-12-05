---
title: vcpkg_build_cmake | Microsoft Learn
description: Use vcpkg_build_cmake to build a cmake project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_build_cmake
updated_at: 2024-09-03T04:17:00.0000000Z
platformId: 2f2b923c-e9c6-4a38-34fd-69837932e97b
---

# vcpkg_build_cmake

Warning

This function has been deprecated in favor of [`vcpkg_cmake_build`](vcpkg_cmake_build).

Build a cmake project.

## Usage

```cmake
vcpkg_build_cmake([DISABLE_PARALLEL] [TARGET <target>])
```

## Parameters

### DISABLE\_PARALLEL

The underlying buildsystem will be instructed to not parallelize

### TARGET

The target passed to the cmake build command (`cmake --build . --target <target>`). If not specified, no target will be passed.

### ADD\_BIN\_TO\_PATH

Adds the appropriate Release and Debug `bin` directories to the path during the build such that executables can run against the in-tree DLLs.

## Notes

This command should be preceded by a call to [`vcpkg_configure_cmake()`](vcpkg_configure_cmake). You can use the alias [`vcpkg_install_cmake()`](vcpkg_configure_cmake) function if your CMake script supports the "install" target

## Examples

- [zlib](https://github.com/Microsoft/vcpkg/blob/master/ports/zlib/portfile.cmake)
- [cpprestsdk](https://github.com/Microsoft/vcpkg/blob/master/ports/cpprestsdk/portfile.cmake)
- [poco](https://github.com/Microsoft/vcpkg/blob/master/ports/poco/portfile.cmake)
- [opencv](https://github.com/Microsoft/vcpkg/blob/master/ports/opencv/portfile.cmake)

## Source

[scripts/cmake/vcpkg_build_cmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_build_cmake.cmake)
