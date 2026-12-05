---
title: vcpkg_extract_archive | Microsoft Learn
description: Learn how to use vcpkg_extract_archive.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_extract_archive
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 5a900be0-b32b-aa86-869d-8d43c2426796
---

# vcpkg_extract_archive

Extract an archive.

Archives can be MSIs, 7zip self extracting executables, or any archive format accepted by CMake's built-in `tar`.

## Usage

```cmake
vcpkg_extract_archive(
    ARCHIVE <path>
    DESTINATION <path>
)
```

## Parameters

### ARCHIVE

Full path to the archive to extract.

### DESTINATION

Full path to a nonexistent path which will be created as a directory, into which the contents of `ARCHIVE` are extracted.

## Source

[scripts/cmake/vcpkg_extract_archive.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_extract_archive.cmake)
