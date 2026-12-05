---
title: vcpkg_execute_required_process | Microsoft Learn
description: Execute a process with logging and fail the build if the command fails.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_execute_required_process
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 87a71075-3065-4475-8558-8e04d3b2769e
---

# vcpkg_execute_required_process

Execute a process with logging and fail the build if the command fails.

## Usage

```cmake
vcpkg_execute_required_process(
    COMMAND <${PERL}> [<arguments>...]
    WORKING_DIRECTORY <${CURRENT_BUILDTREES_DIR}/${TARGET_TRIPLET}-dbg>
    LOGNAME <build-${TARGET_TRIPLET}-dbg>
    [TIMEOUT <seconds>]
    [OUTPUT_VARIABLE <var>]
    [ERROR_VARIABLE <var>]
    [SAVE_LOG_FILES [<relative-path> [ALIAS <unique-alias>]]...]
)
```

## Parameters

### ALLOW\_IN\_DOWNLOAD\_MODE

Allows the command to execute in Download Mode.

### COMMAND

The command to be executed, along with its arguments.

### WORKING\_DIRECTORY

The directory to execute the command in.

### LOGNAME

The prefix to use for the log files. This should be a unique name for different triplets so that the logs don't conflict when building multiple at once.

### TIMEOUT

Optional timeout after which to terminate the command.

### OUTPUT\_VARIABLE

Optional variable to receive stdout of the command.

### OUTPUT\_STRIP\_TRAILING\_WHITESPACE

Removes trailing whitespace before setting `OUTPUT_VARIABLE`.

### ERROR\_VARIABLE

Optional variable to receive stderr of the command.

### ERROR\_STRIP\_TRAILING\_WHITESPACE

Removes trailing whitespace before setting `ERROR_VARIABLE`.

### SAVE\_LOG\_FILES

Optional files to be moved from the working directory to `${CURRENT_BUILDTREES_DIR}`.

This helps to collect relevant log files in CI setups. The files are copied even if the process failed. The target file names are constructed from the `LOGNAME` parameter and the source filename. If the target file name doesn't end in `.log`, this suffix is appended.

*Added in vcpkg version 2023.01.10*

The `ALIAS` parameter after a relative path name replaces the target file name generation with the value of `<unique-alias>`.

## Examples

- [boost-build](https://github.com/Microsoft/vcpkg/blob/master/ports/boost-build/portfile.cmake)
- [ffmpeg](https://github.com/Microsoft/vcpkg/blob/master/ports/ffmpeg/portfile.cmake)
- [vcpkg-cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-cmake/vcpkg_cmake_configure.cmake)

## Source

[scripts/cmake/vcpkg_execute_required_process.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_execute_required_process.cmake)
