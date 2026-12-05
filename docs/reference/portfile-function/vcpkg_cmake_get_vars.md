---
title: vcpkg_cmake_get_vars | Microsoft Learn
description: Use vcpkg_cmake_get_vars to extract certain CMake variables.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_cmake_get_vars
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 3e329382-2ea0-cc43-ad81-4562e061d3db
---

# vcpkg_cmake_get_vars

Runs a cmake configure with a dummy project to extract certain cmake variables

## Usage

```cmake
vcpkg_cmake_get_vars(<out-var>)
```

`vcpkg_cmake_get_vars(<out-var>)` sets `<out-var>` to a path to a generated CMake file, with the detected `CMAKE_*` variables re-exported as `VCPKG_DETECTED_CMAKE_*`.

Additionally sets, for `RELEASE` and `DEBUG`:

- `VCPKG_COMBINED_CXX_FLAGS_<config>`
- `VCPKG_COMBINED_C_FLAGS_<config>`
- `VCPKG_COMBINED_SHARED_LINKER_FLAGS_<config>`
- `VCPKG_COMBINED_STATIC_LINKER_FLAGS_<config>`
- `VCPKG_COMBINED_EXE_LINKER_FLAGS_<config>`

Most users should use these pre-combined flags instead of attempting to read the `VCPKG_DETECTED_*` flags directly.

## Notes

Avoid usage in portfiles.

All calls to `vcpkg_cmake_get_vars` will result in the same output file; the output file is not generated multiple times.

### Basic Usage

```cmake
vcpkg_cmake_get_vars(cmake_vars_file)
include("${cmake_vars_file}")
message(STATUS "detected CXX flags: ${VCPKG_DETECTED_CMAKE_CXX_FLAGS}")
```

## Source

[ports/vcpkg-cmake-get-vars/vcpkg_cmake_get_vars.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-cmake-get-vars/vcpkg_cmake_get_vars.cmake)
