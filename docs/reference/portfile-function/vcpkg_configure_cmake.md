---
title: vcpkg_configure_cmake | Microsoft Learn
description: Use vcpkg_configure_cmake to configure a CMake project.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_configure_cmake
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 240793eb-96f0-3b51-62b8-06924c6b834b
---

# vcpkg_configure_cmake

Warning

This function has been deprecated in favor of [`vcpkg_cmake_configure`](vcpkg_cmake_configure).

Configure CMake for Debug and Release builds of a project.

## Usage

```cmake
vcpkg_configure_cmake(
    SOURCE_PATH <${SOURCE_PATH}>
    [PREFER_NINJA]
    [DISABLE_PARALLEL_CONFIGURE]
    [NO_CHARSET_FLAG]
    [GENERATOR <"NMake Makefiles">]
    [OPTIONS <-DUSE_THIS_IN_ALL_BUILDS=1>...]
    [OPTIONS_RELEASE <-DOPTIMIZE=1>...]
    [OPTIONS_DEBUG <-DDEBUGGABLE=1>...]
    [MAYBE_UNUSED_VARIABLES <OPTION_NAME>...]
)
```

## Parameters

### SOURCE\_PATH

Specifies the directory containing the `CMakeLists.txt`. By convention, this is usually set in the portfile as the variable `SOURCE_PATH`.

### PREFER\_NINJA

Indicates that, when available, vcpkg should use Ninja to perform the build. This should be specified unless the port is known to not work under Ninja.

### DISABLE\_PARALLEL\_CONFIGURE

Disables running the CMake configure step in parallel. This is needed for libraries which write back into their source directory during configure.

This also disables CMAKE\_DISABLE\_SOURCE\_CHANGES.

### NO\_CHARSET\_FLAG

Disables passing `utf-8` as the default character set to `CMAKE_C_FLAGS` and `CMAKE_CXX_FLAGS`.

This is needed for libraries that set their own source code's character set.

### GENERATOR

Specifies the precise generator to use.

This is useful if some project-specific buildsystem has been wrapped in a cmake script that won't perform an actual build. If used for this purpose, it should be set to `"NMake Makefiles"`.

### OPTIONS

Additional options passed to CMake during the configuration.

### OPTIONS\_RELEASE

Additional options passed to CMake during the Release configuration. These are in addition to `OPTIONS`.

### OPTIONS\_DEBUG

Additional options passed to CMake during the Debug configuration. These are in addition to `OPTIONS`.

### MAYBE\_UNUSED\_VARIABLES

Any CMake variables which are explicitly passed in, but which may not be used on all platforms. For example:

```cmake
vcpkg_cmake_configure(
    ...
    OPTIONS
        -DBUILD_EXAMPLE=OFF
    ...
    MAYBE_UNUSED_VARIABLES
        BUILD_EXAMPLE
)
```

### LOGNAME

Name of the log to write the output of the configure call to.

## Notes

This command supplies many common arguments to CMake. To see the full list, examine the source.

## Source

[scripts/cmake/vcpkg_configure_cmake.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_configure_cmake.cmake)
