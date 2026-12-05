---
title: vcpkg_minimum_required | Microsoft Learn
description: Learn how to use vcpkg_minimum_required.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_minimum_required
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 1c5c5b51-75a3-cdc7-677a-613d94a82819
---

# vcpkg_minimum_required

Asserts that the version of the vcpkg program being used to build a port is later than the supplied date, inclusive.

## Usage

```cmake
vcpkg_minimum_required(VERSION 2021-01-13)
```

## Parameters

### VERSION

The date-version to check against.

## Source

[scripts/cmake/vcpkg_minimum_required.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_minimum_required.cmake)
