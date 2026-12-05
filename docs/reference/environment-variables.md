---
title: Environment variables | Microsoft Learn
description: Use environment variables to control how vcpkg works and where it looks for files.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/users/config-environment
updated_at: 2026-10-21T19:29:00.0000000Z
platformId: b642a26d-242b-756d-32c0-64dc2fef545f
---

# Environment variables

## CURL\_CA\_BUNDLE

This environment variable can be set to the path of a certificate authority (CA) bundle file to use for HTTPS downloads. See the [curl documentation for SSL certificates](https://curl.se/docs/sslcerts.html) for more information.

## EDITOR

This environment variable can be set to the full path of an executable to be used for `vcpkg edit`. Please see `vcpkg help edit` for command-specific help.

## VCPKG\_BINARY\_CACHE\_COMPRESSION\_LEVEL

Sets the compression level for binary-cache ZIP archives to a single digit from `0` to `9`. `0` stores files without compression, `1` requests the fastest compression, and `9` requests maximum compression.

The [`--binary-cache-compression-level`](../commands/common-options#binary-cache-compression-level) command-line option takes precedence over this variable. When neither setting is supplied, the archive tool's default compression level is used. Invalid values, including an empty value, are rejected when initializing the binary cache.

This setting affects ZIP creation for binary caching, not NuGet packaging. It does not invalidate existing cache entries.

## VCPKG\_BINARY\_SOURCES

This environment variable adds or removes binary sources. See [Binary Caching](../reference/binarycaching) for more details.

## VCPKG\_DEFAULT\_BINARY\_CACHE

This environment variable redirects the default location to store binary packages. See [Binary Caching](../reference/binarycaching) for more details.

## VCPKG\_DEFAULT\_HOST\_TRIPLET

This environment variable can be set to a triplet name which will be used for unqualified host port references in command lines and all host port references in dependency lists. See [the host-dependencies documentation](host-dependencies) for more information.

## VCPKG\_DEFAULT\_TRIPLET

This environment variable can be set to a triplet name which will be used for unqualified triplet references in command lines.

## VCPKG\_DISABLE\_METRICS

When this environment variable is set, regardless of its value, telemetry collection is disabled.

## VCPKG\_DOWNLOADS

This environment variable can be set to an existing directory to use for storing downloads instead of the internal `downloads/` directory. It should always be set to an absolute path.

## VCPKG\_FEATURE\_FLAGS

This environment variable can be set to a comma-separated list of off-by-default features in vcpkg. These features are subject to change without notice and should be considered highly unstable.

There are no off-by-default feature flags at this time.

## VCPKG\_FORCE\_DOWNLOADED\_BINARIES

This environment variable, if set, ignores the use of the system binaries and will always download and use the version defined by vcpkg.

## VCPKG\_FORCE\_SYSTEM\_BINARIES

This environment variable, if set, suppresses the downloading of CMake and Ninja and forces the use of the system binaries.

## VCPKG\_KEEP\_ENV\_VARS

This environment variable can be set to a list of environment variables, separated by `;`, which will be propagated to the build environment.

The values of the kept variables will not be tracked in package ABIs and will not cause rebuilds when they change. To pass in environment variables that should cause rebuilds on change, see [`VCPKG_ENV_PASSTHROUGH`](triplets#vcpkg_env_passthrough).

Example: `FOO_SDK_DIR;BAR_SDK_DIR`

## VCPKG\_MAX\_CONCURRENCY

This environment variables limits the amount of concurrency used by underlying buildsystems. If unspecified, this defaults to logical cores + 1.

## VCPKG\_NO\_CI

Setting `VCPKG_NO_CI` disables vcpkg's CI environment detection heuristics.

## VCPKG\_NUGET\_REPOSITORY

This environment variable changes the metadata of produced NuGet packages. See [Binary Caching](../reference/binarycaching#nuget) for more details.

## VCPKG\_OVERLAY\_PORTS

This environment variable adds additional [overlay ports or overlay port directories](../concepts/overlay-ports) considered after those listed on the command line. Multiple values are separated with the platform dependent `PATH` separator (Windows `;` | others `:`)

Example (Windows): `C:\custom-ports\boost;C:\custom-ports\sqlite3;C:\other-ports`

## VCPKG\_OVERLAY\_TRIPLETS

This environment variable allows users to add directories to search for triplets.

List paths to overlays using the platform dependent PATH separator (Windows `;`, others `:`)

See [Example: overlay triplets](examples/overlay-triplets-linux-dynamic) for an example.

## VCPKG\_ROOT

This environment variable can be set to a directory to use as the root of the vcpkg instance. This will only be used if the vcpkg executable is not located within a valid root and the command line switch `--vcpkg-root` is unused.

## VCPKG\_USE\_NUGET\_CACHE

This environment variable allows using NuGet's cache for every nuget-based binary source. See [Binary Caching](../reference/binarycaching#nuget) for more details.

## VCPKG\_VISUAL\_STUDIO\_PATH

This environment variable can be set to the full path to a Visual Studio instance on the machine. This Visual Studio instance will be used if the triplet does not override it via the [`VCPKG_VISUAL_STUDIO_PATH`](triplets#vcpkg_visual_studio_path) triplet setting.

Example: `D:\2017`

## VSLANG

This environment variable sets the language vcpkg uses to display messages. It should be set to one of the 14 supported LCIDs (locale identifier, 4-byte value corresponding to a language).

For example: 1033 corresponds to the English (US) language. For a full list of supported LCIDs see [Localization](https://github.com/microsoft/vcpkg-tool/blob/main/docs/localization.md).

## X\_VCPKG\_ASSET\_SOURCES

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

This environment variable allows using a private mirror for all SHA512-tagged assets. See [Asset Caching](assetcaching) for more details.

## X\_VCPKG\_NUGET\_ID\_PREFIX

Adds a prefix to the name of all the binary packages pushed or restored from [NuGet binary caches](../reference/binarycaching#nuget).

For example, when `X_VCPKG_NUGET_ID_PREFIX` is set to `vcpkg_demo-` the `zlib_x64-windows.1.2.13-vcpkg8918746ce8b60474e5ebe68e53355fa70eb05119be913a1d1dc0b930b3b7b6e8.nupkg` binary package becomes `vcpkg_demo-zlib_x64-windows.1.2.13-vcpkg8918746ce8b60474e5ebe68e53355fa70eb05119be913a1d1dc0b930b3b7b6e8.nupkg`.
