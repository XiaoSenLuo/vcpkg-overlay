---
title: vcpkg_qmake_configure | Microsoft Learn
description: Learn how to use vcpkg_qmake_configure.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_qmake_configure
updated_at: 2024-01-29T21:25:00.0000000Z
platformId: 7870fba3-279d-32c9-08cb-6ea7e5f2f8ba
---

# vcpkg_qmake_configure

Configure a qmake-based project.

## Usage

```cmake
vcpkg_qmake_configure(
    SOURCE_PATH <pro_file_path>
    [QMAKE_OPTIONS arg1 [arg2 ...]]
    [QMAKE_OPTIONS_RELEASE arg1 [arg2 ...]]
    [QMAKE_OPTIONS_DEBUG arg1 [arg2 ...]]
    [OPTIONS arg1 [arg2 ...]]
    [OPTIONS_RELEASE arg1 [arg2 ...]]
    [OPTIONS_DEBUG arg1 [arg2 ...]]
)
```

To use this function, you must depend on the helper port `vcpkg-qmake`:

```json
"dependencies": [
  {
    "name": "vcpkg-qmake",
    "host": true
  }
]
```

## Parameters

### SOURCE\_PATH

The path to the \*.pro qmake project file.

### QMAKE\_OPTIONS, QMAKE\_OPTIONS\_RELEASE, QMAKE\_OPTIONS\_DEBUG

Additional options to pass to qmake before `--`.

Typically, these should have the form QMAKE\_X=*&lt;something&gt;* or CONFIG=*&lt;something&gt;*

### OPTIONS, OPTIONS\_RELEASE, OPTIONS\_DEBUG

Additional options to pass to qmake after `--`.

## Triplet Parameters

### VCPKG\_OSX\_DEPLOYMENT\_TARGET

Determines `QMAKE_MACOSX_DEPLOYMENT_TARGET`

### VCPKG\_QMAKE\_COMMAND

Path to qmake.

Defaults to `"${CURRENT_HOST_INSTALLED_DIR}/tools/Qt6/bin/qmake${VCPKG_HOST_EXECUTABLE_SUFFIX}"`.

### VCPKG\_QT\_CONF\_RELEASE

Path to the `qt.config` being used for release mode.

Defaults to `"${CURRENT_INSTALLED_DIR}/tools/Qt6/qt_release.conf"`.

### VCPKG\_QT\_CONF\_DEBUG

Path to the `qt.config` being used for debug mode.

Defaults to `"${CURRENT_INSTALLED_DIR}/tools/Qt6/qt_debug.conf"`

### VCPKG\_QT\_TARGET\_MKSPEC

*Added in `vcpkg-qmake` version `2022-11-16`*.

Qt mkspec to use

### VCPKG\_QMAKE\_OPTIONS\_RELEASE

Extra options to pass to `qmake` in release mode.

### VCPKG\_QMAKE\_OPTIONS\_DEBUG

Extra options to pass to `qmake` in debug mode.

## Source

[ports/vcpkg-qmake/vcpkg_qmake_configure.cmake](https://github.com/Microsoft/vcpkg/blob/master/ports/vcpkg-qmake/vcpkg_qmake_configure.cmake)
