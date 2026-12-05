---
title: vcpkg_build_make | Microsoft Learn
description: Use vcpkg_build_make to build a Makefile project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_build_make
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 0ced11bc-3a4f-91f9-0e76-5d40a00d4636
---

# vcpkg_build_make

Build a Makefile project.

## Usage

```cmake
vcpkg_build_make([BUILD_TARGET <target>]
                 [INSTALL_TARGET <target>]
                 [ADD_BIN_TO_PATH]
                 [ENABLE_INSTALL]
                 [MAKEFILE <makefileName>]
                 [LOGFILE_ROOT <logfileroot>]
                 [DISABLE_PARALLEL]
                 [SUBPATH <path>])
```

### BUILD\_TARGET

The target passed to the make build command (`./make <target>`). If not specified, the 'all' target will be passed.

### INSTALL\_TARGET

The target passed to the make build command (`./make <target>`) if `ENABLE_INSTALL` is used. Defaults to 'install'.

### ADD\_BIN\_TO\_PATH

Adds the appropriate Release and Debug `bin\` directories to the path during the build such that executables can run against the in-tree DLLs.

### ENABLE\_INSTALL

If the port supports the `install` target, use [`vcpkg_install_make()`](vcpkg_install_make) instead.

### MAKEFILE

Specifies the Makefile as a relative path from the root of the sources passed to [`vcpkg_configure_make()`](vcpkg_configure_make).

### LOGFILE\_ROOT

Specifies a log file prefix.

### DISABLE\_PARALLEL

The underlying buildsystem will be instructed to not parallelize.

### SUBPATH

Additional subdirectory to invoke `make` in. Useful if only parts of a port should be built.

## Notes

This command should be preceded by a call to [`vcpkg_configure_make()`](vcpkg_configure_make).

You can use the alias [`vcpkg_install_make()`](vcpkg_install_make) function if your makefile supports the "install" target.

## Source

[scripts/cmake/vcpkg_build_make.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_build_make.cmake)
