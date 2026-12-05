---
title: vcpkg_configure_gn | Microsoft Learn
description: Use vcpkg_configure_gn to generate ninja targets.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_configure_gn
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: dae173fd-2532-1348-28df-bf001a4c0367
---

# vcpkg_configure_gn

Warning

This function has been deprecated in favor of [`vcpkg_gn_configure`](vcpkg_gn_configure).

Generate Ninja (GN) targets

## Usage

```cmake
vcpkg_configure_gn(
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

[scripts/cmake/vcpkg_configure_gn.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_configure_gn.cmake)
