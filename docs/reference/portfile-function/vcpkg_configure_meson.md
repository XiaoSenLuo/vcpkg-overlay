---
title: vcpkg_configure_meson | Microsoft Learn
description: Learn how to use vcpkg_configure_meson.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_configure_meson
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 99a99332-436d-9631-0d45-15687f1543a0
---

# vcpkg_configure_meson

Configure Meson for Debug and Release builds of a project.

## Usage

```cmake
vcpkg_configure_meson(
    SOURCE_PATH <${SOURCE_PATH}>
    [NO_PKG_CONFIG]
    [OPTIONS <-DUSE_THIS_IN_ALL_BUILDS=1>...]
    [OPTIONS_RELEASE <-DOPTIMIZE=1>...]
    [OPTIONS_DEBUG <-DDEBUGGABLE=1>...]
)
```

## Parameters

### SOURCE\_PATH

Specifies the directory containing the `meson.build`. By convention, this is usually set in the portfile as the variable `SOURCE_PATH`.

### OPTIONS

Additional options passed to Meson during the configuration.

### OPTIONS\_RELEASE

Additional options passed to Meson during the Release configuration. These are in addition to `OPTIONS`.

### OPTIONS\_DEBUG

Additional options passed to Meson during the Debug configuration. These are in addition to `OPTIONS`.

### NO\_PKG\_CONFIG

Disable pkg-config setup.

## Notes

This command supplies many common arguments to Meson. To see the full list, examine the source.

## Examples

- [fribidi](https://github.com/Microsoft/vcpkg/blob/master/ports/fribidi/portfile.cmake)
- [libepoxy](https://github.com/Microsoft/vcpkg/blob/master/ports/libepoxy/portfile.cmake)

## Source

[scripts/cmake/vcpkg_configure_meson.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_configure_meson.cmake)
