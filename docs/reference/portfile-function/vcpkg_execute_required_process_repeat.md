---
title: vcpkg_execute_required_process_repeat | Microsoft Learn
description: Learn how to use vcpkg_execute_required_process_repeat.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_execute_required_process_repeat
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: a7a8342b-0c48-98d1-6aac-552805049817
---

# vcpkg_execute_required_process_repeat

Execute a process until the command succeeds, or until the COUNT is reached.

## Usage

```cmake
vcpkg_execute_required_process_repeat(
    COMMAND <cmd> [<arguments>]
    COUNT <num>
    WORKING_DIRECTORY <directory>
    LOGNAME <name>
    [ALLOW_IN_DOWNLOAD_MODE]
)
```

## Source

[scripts/cmake/vcpkg_execute_required_process_repeat.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_execute_required_process_repeat.cmake)
