---
title: Portfile variable reference | Microsoft Learn
description: These are variables set automatically by vcpkg for use in any port.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/variables
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: be1f305a-8b67-40f2-4188-da9ce0d6c815
---

# Portfile variable reference

These are variables set automatically by vcpkg for use in any port. They should not be modified by the port.

Full list of variables is defined in the [vcpkg_common_definitions](https://github.com/microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_common_definitions.cmake) module.

### PORT

The name of the port that is currently being built.

### VERSION

The version of the port that is currently being built.

Does not contain the ["port-version"](../users/versioning#port-version).

### VCPKG\_TARGET\_IS\_&lt;system&gt;

Defined to a true value if building for *&lt;system&gt;*.

Supported systems:

- `VCPKG_TARGET_IS_WINDOWS` (*also true for UWP and MinGW*)
- `VCPKG_TARGET_IS_UWP`
- `VCPKG_TARGET_IS_MINGW`
- `VCPKG_TARGET_IS_LINUX`
- `VCPKG_TARGET_IS_OSX`
- `VCPKG_TARGET_IS_IOS`
- `VCPKG_TARGET_IS_ANDROID`
- `VCPKG_TARGET_IS_FREEBSD`
- `VCPKG_TARGET_IS_OPENBSD`
- `VCPKG_TARGET_IS_EMSCRIPTEN`

### VCPKG\_HOST\_IS\_&lt;system&gt;

Defined to a true value if building on *&lt;system&gt;*.

Supported systems:

- `VCPKG_HOST_IS_WINDOWS`
- `VCPKG_HOST_IS_OSX`
- `VCPKG_HOST_IS_LINUX`
- `VCPKG_HOST_IS_FREEBSD`
- `VCPKG_HOST_IS_OPENBSD`

### VCPKG\_HOST\_PATH\_SEPARATOR

Host specific path separator.

Always use quotes when expanding `VCPKG_HOST_PATH_SEPARATOR` since it may contain a semicolon. For example:

```cmake
set(ENV{SOMEPATH} "$ENV{SOMEPATH}${VCPKG_HOST_PATH_SEPARATOR}${my_extra_path}")
```

### VCPKG\_HOST\_EXECUTABLE\_SUFFIX

Executable suffix for the building system.

This is set to `".exe"` on Windows and `""` on other platforms.

### VCPKG\_TARGET\_EXECUTABLE\_SUFFIX

Executable suffix for the built-for system.

This is set to `".exe"` when `VCPKG_TARGET_IS_WINDOWS` and `""` otherwise.

### VCPKG\_HOST\_BUNDLE\_SUFFIX

Bundle suffix of the building system.

### VCPKG\_TARGET\_BUNDLE\_SUFFIX

Bundle suffix of the built-for system.

### VCPKG\_TARGET\_STATIC\_LIBRARY\_PREFIX

Static library prefix for the built-for system.

See also [`CMAKE_STATIC_LIBRARY_PREFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_STATIC_LIBRARY_PREFIX.html).

### VCPKG\_TARGET\_STATIC\_LIBRARY\_SUFFIX

Static library suffix for the built-for system.

See also [`CMAKE_STATIC_LIBRARY_SUFFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_STATIC_LIBRARY_SUFFIX.html).

### VCPKG\_TARGET\_SHARED\_LIBRARY\_PREFIX

Shared (dynamic) library prefix for the built-for system.

See also [`CMAKE_SHARED_LIBRARY_PREFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_SHARED_LIBRARY_PREFIX.html).

### VCPKG\_TARGET\_SHARED\_LIBRARY\_SUFFIX

Shared (dynamic) library suffix for the built-for system.

See also [`CMAKE_SHARED_LIBRARY_SUFFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_SHARED_LIBRARY_SUFFIX.html).

### VCPKG\_TARGET\_IMPORT\_LIBRARY\_PREFIX

Import library prefix for the built-for system.

See also [`CMAKE_IMPORT_LIBRARY_PREFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_IMPORT_LIBRARY_PREFIX.html).

### VCPKG\_TARGET\_IMPORT\_LIBRARY\_SUFFIX

Import library suffix for the built-for system.

See also [`CMAKE_IMPORT_LIBRARY_SUFFIX`](https://cmake.org/cmake/help/latest/variable/CMAKE_IMPORT_LIBRARY_SUFFIX.html).

### VCPKG\_FIND\_LIBRARY\_PREFIXES

Prefixes used for [`find_library()`](https://cmake.org/cmake/help/latest/command/find_library.html) calls in portfiles.

These are set to

### VCPKG\_FIND\_LIBRARY\_SUFFIXES

Suffixes used for [`find_library()`](https://cmake.org/cmake/help/latest/command/find_library.html) calls in portfiles.

### TARGET\_TRIPLET

The name of the [triplet](../users/triplets) being built for.

### CURRENT\_INSTALLED\_DIR

The absolute path to the installed files for the target triplet.

### HOST\_TRIPLET

The name of the [triplet](../users/triplets) that matches the building system.

### CURRENT\_HOST\_INSTALLED\_DIR

The absolute path to the installed files for the host triplet.

### VCPKG\_CROSSCOMPILING

Whether vcpkg is compiling for a different system than the building machine.

This is the same as comparing `TARGET_TRIPLET` and `HOST_TRIPLET` for equality. If the triplets are different, ports must not assume that they can run the results of a build.

For example, when compiling for Android from MacOS, `VCPKG_CROSSCOMPILING` will be set to a true value.
