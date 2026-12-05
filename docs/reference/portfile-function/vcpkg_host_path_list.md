---
title: vcpkg_host_path_list | Microsoft Learn
description: Learn how to use vcpkg_host_path_list.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_host_path_list
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 3a87f1e5-e151-f44c-42d3-c313fc12a210
---

# vcpkg_host_path_list

Modify a host path list variable (PATH, INCLUDE, LIBPATH, etc.)

## Usage

```cmake
vcpkg_host_path_list(PREPEND <list-var> [<path>...])
vcpkg_host_path_list(APPEND <list-var> [<path>...])
vcpkg_host_path_list(SET <list-var> [<path>...])
```

`<list-var>` may be either a regular variable name, or `ENV{variable-name}`, in which case `vcpkg_host_path_list` will modify the environment.

`vcpkg_host_path_list` adds all of the paths passed to it to `<list-var>`; `PREPEND` puts them before the existing list, so that they are searched first; `APPEND` places them after the existing list, so they would be searched after the paths which are already in the variable, and `SET` replaces the value of the existing list.

For all of `APPEND`, `PREPEND`, and `SET`, the paths are added (and thus searched) in the order received.

If no paths are passed to `APPEND` or `PREPEND`, nothing will be done; for `SET`, the variable will be set to the empty string.

## Source

[scripts/cmake/vcpkg_host_path_list.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_host_path_list.cmake)
