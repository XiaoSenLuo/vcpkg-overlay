---
title: vcpkg_extract_source_archive_ex | Microsoft Learn
description: Learn how to use vcpkg_extract_source_archive_ex.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_extract_source_archive_ex
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 485a85f5-417c-e0b4-b6a3-5e71a09ee92c
---

# vcpkg_extract_source_archive_ex

Warning

This function has been deprecated in favor of [`vcpkg_extract_source_archive()`](vcpkg_extract_source_archive).

Extract an archive.

## Usage

```cmake
vcpkg_extract_source_archive_ex(
    [OUT_SOURCE_PATH <out-var>]
    [<options>...]
)
```

This command forwards all options to [`vcpkg_extract_source_archive()`](vcpkg_extract_source_archive), with `<out-var>` as the first argument. Equivalent to `vcpkg_extract_source_archive(<out-var> <options>...)`. For parameter help, see the documentation for [`vcpkg_extract_source_archive()`](vcpkg_extract_source_archive).

## Source

[`scripts/cmake/vcpkg_extract_source_archive_ex.cmake`](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_extract_source_archive_ex.cmake)
