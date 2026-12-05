---
title: vcpkg_build_ninja | Microsoft Learn
description: Use vcpkg_build_ninja to build a ninja project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_build_ninja
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 0af6c0a7-aa6e-88cf-7f33-63d0598f39a5
---

# vcpkg_build_ninja

Build a ninja project.

## Usage

```cmake
vcpkg_build_ninja(
    [TARGETS <target>...]
)
```

## Parameters

### TARGETS

Only build the specified targets.

## Source

[scripts/cmake/vcpkg_build_ninja.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_build_ninja.cmake)
