---
title: vcpkg_restore_env_variables | Microsoft Learn
description: Learn how to use vcpkg_restore_env_variables.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_restore_env_variables
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 0df5b1e9-bceb-e665-17c5-1cffbc6f1431
---

# vcpkg_restore_env_variables

Restore a set of environment variables.

## Usage

```cmake
vcpkg_restore_env_variables(VARS [<environment-variable>...])
```

### VARS

The variables to restore.

## Notes

See [`vcpkg_backup_env_variables()`](vcpkg_backup_env_variables).

## Source

[scripts/cmake/vcpkg_backup_restore_env_vars.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_backup_restore_env_vars.cmake)
