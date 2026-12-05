---
title: vcpkg_install_nmake | Microsoft Learn
description: Learn how to use vcpkg_install_nmake.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_install_nmake
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 5b9a9a45-0c7d-c6b7-1f6f-f76ef24ee33d
---

# vcpkg_install_nmake

Build and install a msvc makefile project.

## Usage

```cmake
vcpkg_install_nmake(
    SOURCE_PATH <${SOURCE_PATH}>
    [PROJECT_SUBPATH <${SUBPATH}>]
    [PROJECT_NAME <${MAKEFILE_NAME}>]
    [CL_LANGUAGE <language-name>]
    [PREFER_JOM]
    [PRERUN_SHELL <${SHELL_PATH}>]
    [PRERUN_SHELL_DEBUG <${SHELL_PATH}>]
    [PRERUN_SHELL_RELEASE <${SHELL_PATH}>]
    [OPTIONS <-DUSE_THIS_IN_ALL_BUILDS=1>...]
    [OPTIONS_RELEASE <-DOPTIMIZE=1>...]
    [OPTIONS_DEBUG <-DDEBUGGABLE=1>...]
    [TARGET <all>...]
)
```

## Parameters

### SOURCE\_PATH

Specifies the directory containing the source files. By convention, this is usually set in the portfile as the variable `SOURCE_PATH`.

### PROJECT\_SUBPATH

Specifies the sub directory containing the makefile.

### PROJECT\_NAME

Specifies the name of the makefile. Default is `makefile.vc`

### CL\_LANGUAGE

Specifies the language for setting up flags in the `_CL_` environment variable. The default language is `CXX`. To disable the modification of `_CL_`, use `NONE`.

### PREFER\_JOM

Specifies that a parallel build with `jom` should be attempted. This is useful for faster builds of makefiles which process many independent targets and which cannot benefit from the `/MP` cl option. To mitigate issues with concurrency-unaware makefiles, a normal `nmake` build is run after `jom` errors.

### PRERUN\_SHELL

Script that needs to be called before build.

### PRERUN\_SHELL\_DEBUG

Script that needs to be called before debug build.

### PRERUN\_SHELL\_RELEASE

Script that needs to be called before release build.

### OPTIONS

Additional options passed to the build command.

### OPTIONS\_RELEASE

Additional options passed to the build command for the release build. These are in addition to `OPTIONS`.

### OPTIONS\_DEBUG

Additional options passed to the build command for the debug build. These are in addition to `OPTIONS`.

### TARGET

The list of targets passed to the build command. If not specified, target `all` will be passed.

## Notes

This command transparently forwards to [`vcpkg_build_nmake()`](vcpkg_build_nmake), adding `ENABLE_INSTALL`.

## Examples

- [libspatialite](https://github.com/microsoft/vcpkg/blob/master/ports/libspatialite/portfile.cmake)
- [tcl](https://github.com/microsoft/vcpkg/blob/master/ports/tcl/portfile.cmake)

## Source

[scripts/cmake/vcpkg_install_nmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_install_nmake.cmake)
