---
title: vcpkg_qmake_install | Microsoft Learn
description: Use vcpkg_qmake_install to build a QMake project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_qmake_install
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: cbadf006-8429-e167-0fa6-7090dc38b845
---

# vcpkg_qmake_install

*Added in `vcpkg-qmake` version `2022-11-16`*.

Build and install a qmake project previously configured with [`vcpkg_qmake_configure()`](vcpkg_qmake_configure).

```cmake
vcpkg_qmake_install(...)
```

To use this function, you must depend on the helper port `vcpkg-qmake`:

```json
"dependencies": [
  {
    "name": "vcpkg-qmake",
    "host": true
  }
]
```

### Parameters:

[See `vcpkg_qmake_install()`](vcpkg_qmake_install).

### Notes:

This command transparently forwards to [`vcpkg_qmake_install()`](vcpkg_qmake_install) and appends the 'install' target

## Source

[ports/vcpkg-qmake/vcpkg_qmake_install.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-qmake/vcpkg_qmake_install.cmake)
