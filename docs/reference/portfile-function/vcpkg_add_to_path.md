---
title: vcpkg_add_to_path | Microsoft Learn
description: Use vcpkg_add_to_path to add directories to the PATH.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_add_to_path
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: bfa3ab5c-42f2-4a8d-ff12-ce1d6954b73d
---

# vcpkg_add_to_path

Add a directory or directories to the PATH environment variable.

## Usage

```cmake
vcpkg_add_to_path([PREPEND] [<path>...])
```

## Parameters

### PREPEND

Prepend items to the PATH environment variable instead of appending.

### `<path>...`

Paths to append to the PATH environment variable.

## Examples

- [folly](https://github.com/Microsoft/vcpkg/blob/master/ports/folly/portfile.cmake)
- [z3](https://github.com/Microsoft/vcpkg/blob/master/ports/z3/portfile.cmake)

## Source

[scripts/cmake/vcpkg_add_to_path.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_add_to_path.cmake)
