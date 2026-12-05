---
title: vcpkg_install_gn | Microsoft Learn
description: Learn how to use vcpkg_install_gn.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_gn
updated_at: 2024-09-03T04:17:00.0000000Z
platformId: db7237bb-129d-ab63-264e-6c5210d247cf
---

# vcpkg_install_gn

Warning

This function has been deprecated in favor of [`vcpkg_gn_install`](vcpkg_gn_install).

Installs a GN project.

To build a GN project without installing, use [`vcpkg_build_ninja()`](vcpkg_build_ninja).

## Usage

```cmake
vcpkg_install_gn(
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

[`scripts/cmake/vcpkg_install_gn.cmake`](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_gn.cmake)
