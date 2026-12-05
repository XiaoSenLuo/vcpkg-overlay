---
title: vcpkg_copy_pdbs | Microsoft Learn
description: Learn how to use vcpkg_copy_pdbs.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_copy_pdbs
updated_at: 2024-03-26T18:33:00.0000000Z
platformId: 04900dd5-da36-e06a-8e0b-2143d39c1ec3
---

# vcpkg_copy_pdbs

Automatically locate pdbs in the build tree and copy them adjacent to all DLLs.

## Usage

```cmake
vcpkg_copy_pdbs(
    [BUILD_PATHS <glob>...])
```

## Parameters

### BUILD\_PATHS

Patterns which will be passed to `file(GLOB_RECURSE)`, for locating DLLs.

Defaults to:

- `${CURRENT_PACKAGES_DIR}/bin/*.dll`
- `${CURRENT_PACKAGES_DIR}/debug/bin/*.dll`

## Notes

This command should be called by all portfiles after they have finished rearranging the binary output.

## Examples

- [zlib](https://github.com/Microsoft/vcpkg/blob/master/ports/zlib/portfile.cmake)

## Source

[scripts/cmake/vcpkg_copy_pdbs.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_copy_pdbs.cmake)
