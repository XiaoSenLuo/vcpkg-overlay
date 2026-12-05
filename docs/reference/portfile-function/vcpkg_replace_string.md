---
title: vcpkg_replace_string | Microsoft Learn
description: Learn how to use vcpkg_replace_string.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_replace_string
updated_at: 2024-07-22T06:58:00.0000000Z
platformId: 0609df37-d401-6d89-e52b-954ba65c6659
---

# vcpkg_replace_string

Replace a string in a file.

## Usage

```cmake
vcpkg_replace_string(<filename> <match> <replace> [REGEX] [IGNORE_UNCHANGED])
```

## Parameters

### `<filename>`

The path to the file to modify.

### `<match>`

The string to match.

### `<replace>`

The string to replace all matched sequences with.

### `[REGEX]`

If this argument is present, the `<match>` argument is treated as a regular expression.

### `[IGNORE_UNCHANGED]`

Disable the warning if the file is not changed.

## Source

[scripts/cmake/vcpkg_replace_string.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_replace_string.cmake)
