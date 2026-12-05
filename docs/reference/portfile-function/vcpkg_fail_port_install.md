---
title: vcpkg_fail_port_install | Microsoft Learn
description: Learn how to use vcpkg_fail_port_install.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_fail_port_install
updated_at: 2024-10-29T22:26:00.0000000Z
platformId: c510e24f-e068-ec76-82bf-6199e95a6d81
---

# vcpkg_fail_port_install

Warning

This function has been deprecated in favor of the [`supports` field](../../reference/vcpkg-json#supports).

Checks common requirements and fails the current portfile with a (default) error message

## Usage

```cmake
vcpkg_fail_port_install(
    [ALWAYS]
    [MESSAGE <"Reason for failure">]
    [ON_TARGET <Windows> [<OSX> ...]]
    [ON_ARCH <x64> [<arm> ...]]
    [ON_CRT_LINKAGE <static> [<dynamic> ...]]
    [ON_LIBRARY_LINKAGE <static> [<dynamic> ...]]
)
```

## Parameters

### MESSAGE

Additional failure message. If none is given, a default message will be displayed depending on the failure condition.

### ALWAYS

Will always fail early

### ON\_TARGET

Targets for which the build should fail early. Valid targets are `<target>` from `VCPKG_IS_TARGET_<target>` (see `vcpkg_common_definitions.cmake`).

### ON\_ARCH

Architecture for which the build should fail early.

### ON\_CRT\_LINKAGE

CRT linkage for which the build should fail early.

### ON\_LIBRARY\_LINKAGE

Library linkage for which the build should fail early.

## Source

[scripts/cmake/vcpkg_fail_port_install.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_fail_port_install.cmake)
