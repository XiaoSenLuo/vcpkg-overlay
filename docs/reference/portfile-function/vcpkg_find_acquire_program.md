vcpkg_find_acquire_program---
title: vcpkg_find_acquire_program | Microsoft Learn
description: Learn how to use vcpkg_find_acquire_program.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_find_acquire_program
updated_at: 2025-02-06T17:18:00.0000000Z
platformId: 793c1b7e-9653-3f15-d293-c938c7ab0d0f
---

# vcpkg_find_acquire_program

Download or find a well-known tool.

## Usage

```cmake
vcpkg_find_acquire_program(<program>)
```

## Parameters

### program

This variable specifies both the program to be acquired as well as the out parameter that will be set to the path of the program executable.

## Notes

The current list of programs includes:

- 7Z
- BISON
- CLANG
- DARK
- DOXYGEN
- FLEX
- GASPREPROCESSOR
- GPERF
- PERL
- PYTHON2
- PYTHON3
- GIT
- GN
- GO
- JOM
- MESON
- NASM
- NINJA
- NUGET
- SCONS
- SWIG
- YASM

msys2 has a dedicated helper function: [`vcpkg_acquire_msys`](vcpkg_acquire_msys).

## Examples

- [ffmpeg](https://github.com/Microsoft/vcpkg/blob/master/ports/ffmpeg/portfile.cmake)

## Source

[`scripts/cmake/vcpkg_find_acquire_program.cmake`](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_find_acquire_program.cmake)
