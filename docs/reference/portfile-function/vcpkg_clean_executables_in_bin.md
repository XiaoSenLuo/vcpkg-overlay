---
title: vcpkg_clean_executables_in_bin | Microsoft Learn
description: Use vcpkg_clean_executables_in_bin to remove specified executables.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_clean_executables_in_bin
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: c40d9af3-d141-dac8-5ed3-544e28680e90
---

# vcpkg_clean_executables_in_bin

Remove specified executables found in `${CURRENT_PACKAGES_DIR}/bin` and `${CURRENT_PACKAGES_DIR}/debug/bin`. If, after all specified executables have been removed, and the `bin` and `debug/bin` directories are empty, then also delete `bin` and `debug/bin` directories.

## Usage

```cmake
vcpkg_clean_executables_in_bin(
    FILE_NAMES <file1>...
)
```

## Parameters

### FILE\_NAMES

A list of executable filenames without extension.

## Notes

Generally, there is no need to call this function manually. Instead, pass an extra `AUTO_CLEAN` argument when calling [`vcpkg_copy_tools()`](vcpkg_copy_tools#auto_clean).

## Source

[scripts/cmake/vcpkg_clean_executables_in_bin.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_clean_executables_in_bin.cmake)
