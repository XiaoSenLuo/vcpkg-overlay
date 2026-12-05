---
title: vcpkg_execute_in_download_mode | Microsoft Learn
description: Learn how to use vcpkg_execute_in_download_mode.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_execute_in_download_mode
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 3e196583-a8c9-4f50-ab8c-669fce4de9e1
---

# vcpkg_execute_in_download_mode

Execute a process even in download mode.

## Usage

```cmake
vcpkg_execute_in_download_mode(
    ...
)
```

The signature of this function is identical to `execute_process()`.

For more details, see [`execute_process()`](https://cmake.org/cmake/help/latest/command/execute_process.html).

## Source

[`scripts/cmake/vcpkg_execute_in_download_mode.cmake`](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_execute_in_download_mode.cmake)
