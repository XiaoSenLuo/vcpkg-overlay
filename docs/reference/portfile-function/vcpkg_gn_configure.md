---
title: vcpkg_gn_configure | Microsoft Learn
description: Learn how to use vcpkg_gn_configure.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_gn_configure
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 9fd44bb0-76a2-fe39-0bea-a72e20440a4c
---

# vcpkg_gn_configure

Generate Ninja (GN) targets

## Usage

```cmake
vcpkg_gn_configure(
    SOURCE_PATH <SOURCE_PATH>
    [OPTIONS <OPTIONS>]
    [OPTIONS_DEBUG <OPTIONS_DEBUG>]
    [OPTIONS_RELEASE <OPTIONS_RELEASE>]
)
```

## Parameters

### SOURCE\_PATH (required)

The path to the GN project.

### OPTIONS

Options to be passed to both the debug and release targets. The options must be provided as a space-separated string.

### OPTIONS\_DEBUG (space-separated string)

Options to be passed to the debug target.

### OPTIONS\_RELEASE (space-separated string)

Options to be passed to the release target.

## Source

[ports/vcpkg-gn/vcpkg_gn_configure.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-gn/vcpkg_gn_configure.cmake)
