---
title: vcpkg_download_distfile | Microsoft Learn
description: Learn how to use vcpkg_download_distfile.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/maintainers/functions/vcpkg_download_distfile
updated_at: 2026-05-28T20:37:00.0000000Z
platformId: f2574e63-b7ae-cf8f-2d74-8c31f70b4dc0
---

# vcpkg_download_distfile

Download and cache a file needed for this port.

This helper should always be used instead of CMake's built-in `file(DOWNLOAD)` command, as it enables features like [Asset Caching](../../users/assetcaching).

If possible, one of the `vcpkg_from_` functions should be used rather than calling this function directly, such as one of the following:

- [`vcpkg_from_bitbucket`](vcpkg_from_bitbucket)
- [`vcpkg_from_git`](vcpkg_from_git)
- [`vcpkg_from_github`](vcpkg_from_github)
- [`vcpkg_from_gitlab`](vcpkg_from_gitlab)
- [`vcpkg_from_sourceforge`](vcpkg_from_sourceforge)

## Usage

```cmake
vcpkg_download_distfile(
    <out-var>
    URLS <http://mainUrl> <http://mirror1>...
    FILENAME <output.zip>
    SHA512 <5981de...>
    [ALWAYS_REDOWNLOAD]
)
```

## Parameters

### out-var

The name of the out variable to be set with the full path to the downloaded file.

This variable can then immediately be passed to [`vcpkg_extract_source_archive`](vcpkg_extract_source_archive) for sources.

Conventionally, `ARCHIVE` is used as the out variable name.

```cmake
vcpkg_download_distfile(
    ARCHIVE #this is the out-var
    URLS "https://downloads.apache.org/apr/apr-${VERSION}.tar.bz2"
    FILENAME "apr-${VERSION}.tar.bz2"
    SHA512 629b60680d1244641828019db903a1b199e8a19c8f27a5132b93faacb381ce561f88463345ab019258f1f1e8cfdf8aa986ac815153a8e7e04a22b3932f9fedd2
)
```

### URLS

A list of URLs to be consulted. They will be tried in order until one of the downloaded files successfully matches the SHA512 given.

### FILENAME

The local name for the file. Files are shared between ports, so the file may need to be renamed to make it clearly attributed to this port and avoid conflicts.

### SHA512

The expected hash for the file.

If this doesn't match the downloaded version, the build will be terminated with a message describing the mismatch.

### QUIET

Suppress output on cache hit

### SKIP\_SHA512

Skip SHA512 hash check for file.

This switch is only valid when building with the `--head` command line flag.

### ALWAYS\_REDOWNLOAD

Avoid caching; this is a REST call or otherwise unstable.

Requires `SKIP_SHA512`.

### HEADERS

A list of headers to append to the download request. This can be used for authentication during a download.

Headers should be specified as `"<header-name>: <header-value>"`.

## Examples

- [apr](https://github.com/Microsoft/vcpkg/blob/master/ports/apr/portfile.cmake)

## Source

[scripts/cmake/vcpkg_download_distfile.cmake](https://github.com/Microsoft/vcpkg/blob/master/scripts/cmake/vcpkg_download_distfile.cmake)
