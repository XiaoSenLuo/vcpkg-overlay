---
title: vcpkg_get_program_files_platform_bitness | Microsoft Learn
description: Learn how to use vcpkg_get_program_files_platform_bitness.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_get_program_files_platform_bitness
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 21feb094-b5b8-928a-20e6-2ce35727b6eb
---

# vcpkg_get_program_files_platform_bitness

Get the Program Files directory of the current platform's bitness: either `$ENV{ProgramW6432}` on 64-bit windows, or `$ENV{PROGRAMFILES}` on 32-bit windows.

## Usage

```cmake
vcpkg_get_program_files_platform_bitness(<variable>)
```

## Source

[scripts/cmake/vcpkg_get_program_files_platform_bitness.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_get_program_files_platform_bitness.cmake)
