---
title: vcpkg_gn_install | Microsoft Learn
description: Learn how to use vcpkg_gn_install.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_gn_install
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 5218779b-8538-8ec4-8029-ed5bb4dfd787
---

# vcpkg_gn_install

Installs a GN project.

In order to build a GN project without installing, use [`vcpkg_build_ninja()`](vcpkg_build_ninja).

## Usage

```cmake
vcpkg_gn_install(
     SOURCE_PATH <SOURCE_PATH>
     [TARGETS <target>...]
)
```

## Parameters

### SOURCE\_PATH

The path to the source directory

### TARGETS

Only install the specified targets.

Include files must be handled separately.

## Source

[ports/vcpkg-gn/vcpkg_gn_install.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-gn/vcpkg_gn_install.cmake)
