---
title: vcpkg_build_nmake | Microsoft Learn
description: Use vcpkg_build_nmake to build an NMake Makefile project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_build_nmake
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 2a61603d-e52d-e8af-caad-c71653d85d3c
---

# vcpkg_build_nmake

Build an NMake Makefile project.

## Usage

```cmake
vcpkg_build_nmake(
    SOURCE_PATH <${SOURCE_PATH}>
    [PROJECT_SUBPATH <${SUBPATH}>]
    [PROJECT_NAME <${MAKEFILE_NAME}>]
    [LOGFILE_ROOT <prefix>]
    [CL_LANGUAGE <language-name>]
    [PREFER_JOM]
    [PRERUN_SHELL <${SHELL_PATH}>]
    [PRERUN_SHELL_DEBUG <${SHELL_PATH}>]
    [PRERUN_SHELL_RELEASE <${SHELL_PATH}>]
    [OPTIONS <-DUSE_THIS_IN_ALL_BUILDS=1>...]
    [OPTIONS_RELEASE <-DOPTIMIZE=1>...]
    [OPTIONS_DEBUG <-DDEBUGGABLE=1>...]
    [TARGET <all>...]
    [ENABLE_INSTALL]
)
```

## Parameters

### SOURCE\_PATH

Specifies the directory containing the source files. By convention, this is usually set in the portfile as the variable `SOURCE_PATH`.

### PROJECT\_SUBPATH

Specifies the sub directory containing the makefile.

### PROJECT\_NAME

Specifies the name of the makefile. Default is `makefile.vc`.

### LOGFILE\_ROOT

Specifies a log file prefix.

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

### ENABLE\_INSTALL

Adds `install` to the list of targets passed to the build command, and passes the install prefix in the `INSTALLDIR` makefile variable.

## Notes

You can use the alias [`vcpkg_install_nmake()`](vcpkg_install_nmake) function if your makefile supports the "install" target.

## Examples

- [librttopo](https://github.com/microsoft/vcpkg/blob/master/ports/librttopo/portfile.cmake)

## Source

[scripts/cmake/vcpkg_build_nmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_build_nmake.cmake)
