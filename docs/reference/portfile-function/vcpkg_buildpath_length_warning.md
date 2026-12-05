---
title: vcpkg_buildpath_length_warning | Microsoft Learn
description: Enable a warning if the vcpkg installation path is too long for a package.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_buildpath_length_warning
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: dc345af2-3d3d-1444-da49-4586d668f25d
---

# vcpkg_buildpath_length_warning

Warns the user if their vcpkg installation path might be too long for the package they're installing.

## Usage

```cmake
vcpkg_buildpath_length_warning(<N>)
```

## Parameters

### `<N>`

Warns the user if the number of bytes in the path to `buildtrees` is bigger than `N`.

## Notes

This function only emits a warning and must not be used for correctness.

## Source

[scripts/cmake/vcpkg_buildpath_length_warning.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_buildpath_length_warning.cmake)
