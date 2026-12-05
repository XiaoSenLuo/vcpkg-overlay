---
title: vcpkg_copy_tool_dependencies | Microsoft Learn
description: Learn how to use vcpkg_copy_tool_dependencies.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_copy_tool_dependencies
updated_at: 2026-07-01T18:58:00.0000000Z
platformId: 3be5e7de-9590-6db2-9c1a-67abe7d8efe9
---

# vcpkg_copy_tool_dependencies

Copy all DLL dependencies of built tools into the tool folder.

## Usage

```cmake
vcpkg_copy_tool_dependencies(<${CURRENT_PACKAGES_DIR}/tools/${PORT}>)
```

## Parameters

The path to the directory containing the tools.

## Notes

This command should always be called by portfiles after they have finished rearranging the binary output, if they have any tools.

On Windows, this command uses the built-in `vcpkg z-applocal` implementation to copy dependencies by default. Set `VCPKG_USE_LEGACY_APPLOCAL` to use the legacy PowerShell `applocal.ps1` implementation.

## Source

[scripts/cmake/vcpkg_copy_tool_dependencies.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_copy_tool_dependencies.cmake)
