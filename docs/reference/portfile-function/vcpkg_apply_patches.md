---
title: vcpkg_apply_patches | Microsoft Learn
description: Use vcpkg_apply_patches to apply a set of patches to a source tree.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_apply_patches
updated_at: 2024-09-03T04:17:00.0000000Z
platformId: 559ead9e-e360-6360-ed1f-473dd459696c
---

# vcpkg_apply_patches

Warning

This function has been deprecated in favor of the `PATCHES` argument to [`vcpkg_from_github()`](vcpkg_from_github#patches) and similar functions.

Apply a set of patches to a source tree.

## Usage

```cmake
vcpkg_apply_patches(
    SOURCE_PATH <${SOURCE_PATH}>
    [QUIET]
    PATCHES <patch1.patch>...
)
```

## Source

[scripts/cmake/vcpkg_apply_patches.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_apply_patches.cmake)
