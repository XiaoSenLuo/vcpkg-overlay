---
title: vcpkg_find_fortran | Microsoft Learn
description: Learn how to use vcpkg_find_fortran.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_find_fortran
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 2f27f652-621a-7244-a227-46782e04976d
---

# vcpkg_find_fortran

Checks if a Fortran compiler can be found. Windows(x86/x64) Only: If not it will switch/enable MinGW gfortran and return required cmake args for building.

## Usage

```cmake
vcpkg_find_fortran(<out_var>)
```

## Example

```cmake
vcpkg_find_fortran(fortran_args)
# ...
vcpkg_cmake_configure(...
    OPTIONS
        ${fortran_args}
)
```

## Source

[scripts/cmake/vcpkg_find_fortran.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_find_fortran.cmake)
