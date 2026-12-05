---
title: vcpkg_execute_build_process | Microsoft Learn
description: Learn how to use vcpkg_execute_build_process.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_execute_build_process
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: a1d75501-6d31-9fab-c29f-52d828f9c781
---

# vcpkg_execute_build_process

Execute a required build process

## Usage

```cmake
vcpkg_execute_build_process(
    COMMAND <cmd> [<args>...]
    [NO_PARALLEL_COMMAND <cmd> [<args>...]]
    WORKING_DIRECTORY </path/to/dir>
    LOGNAME <log_name>
)
```

## Parameters

### COMMAND

The command to be executed, along with its arguments.

### NO\_PARALLEL\_COMMAND

Optional parameter which specifies a non-parallel command to attempt if a failure potentially due to parallelism is detected.

### WORKING\_DIRECTORY

The directory to execute the command in.

### LOGNAME

The prefix to use for the log files.

This should be a unique name for different triplets so that the logs don't conflict when building multiple at once.

## Source

[scripts/cmake/vcpkg_execute_build_process.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_execute_build_process.cmake)
