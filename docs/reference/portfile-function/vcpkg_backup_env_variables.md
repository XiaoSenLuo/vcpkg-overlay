---
title: vcpkg_backup_env_variables | Microsoft Learn
description: Use vcpkg_backup_env_variables to backup a set of environment variables.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_backup_env_variables
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: 49877f4d-1e88-f8da-b29b-e1915750fe89
---

# vcpkg_backup_env_variables

Backup a set of environment variables.

## Usage

```cmake
vcpkg_backup_env_variables(VARS [<environment-variable>...])
```

### VARS

The variables to backup.

## Notes

Variables are backed up into the current scope. You must call [`vcpkg_restore_env_variables()`](vcpkg_restore_env_variables) from the same scope as `vcpkg_backup_env_variables()`.

`vcpkg_restore_env_variables()` does not destroy the variables backed up with `vcpkg_backup_env_variables()` and so can be called multiple times within the same scope to reset back to the original values.

## Source

[scripts/cmake/vcpkg_backup_restore_env_vars.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_backup_restore_env_vars.cmake)
