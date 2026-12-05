---
title: Binary caching configuration | Microsoft Learn
description: Reference documentation for the binary caching configuration syntax.
canonicalUrl: https://learn.microsoft.com/en-us/vcpkg/reference/binarycaching
updated_at: 2026-10-21T19:29:00.0000000Z
platformId: 9b611b6c-ee98-d8cd-ae21-997a91e7aff8
---

# Binary caching configuration

## Configuration Syntax

Binary caching is configured with the environment variable `VCPKG_BINARY_SOURCES` (set to `<source>;<source>;...`) and the command line option [`--binarysource=<source>`](../commands/common-options#binarysource). Options are evaluated first from the environment, then from the command line. Binary caching can be completely disabled by passing `--binarysource=clear` as the last command line option.

| Form | Description |
| --- | --- |
| `clear` | Disable all previous sources (including the default) |
| `default[,<rw>]` | Adds the default files provider |
| `files,<absolute path>[,<rw>]` | Adds a file-based location |
| `nuget,<uri>[,<rw>]` | Adds a NuGet-based source; equivalent to the `-Source` parameter of the NuGet CLI |
| `nugetconfig,<path>[,<rw>]` | Adds a NuGet-config-file-based source; equivalent to the `-Config` parameter of the NuGet CLI. |
| `nugettimeout,<seconds>` | Specifies a timeout for NuGet network operations; equivalent to the `-Timeout` parameter of the NuGet CLI. |
| `http,<url_template>[,<rw>[,<header>]]` | Adds a custom http-based location. |
| `x-azblob,<baseuri>,<sas>[,<rw>]` | **Experimental: will change or be removed without warning**Adds an Azure Blob Storage source using a Shared Access Signature. |
| `x-azcopy,<baseuri>,[,<rw>]` | **Experimental: will change or be removed without warning**Adds an Azure Blob Storage. Supports [Microsoft Entra ID](/en-us/entra/fundamentals/whatis). Uses the [AzCopy tool](/en-us/azure/storage/common/storage-use-azcopy-v10). |
| `x-azcopy-sas,<baseuri>,<sas>[,<rw>]` | **Experimental: will change or be removed without warning**Adds an Azure Blob Storage source using a Shared Access Signature. Uses the [AzCopy tool](/en-us/azure/storage/common/storage-use-azcopy-v10). |
| `x-gcs,<prefix>[,<rw>]` | **Experimental: will change or be removed without warning**Adds a Google Cloud Storage (GCS) source. |
| `x-aws,<prefix>[,<rw>]` | **Experimental: will change or be removed without warning**Adds an AWS S3 source. |
| `x-aws-config,<parameter>` | **Experimental: will change or be removed without warning**Configure all AWS S3 providers. |
| `x-cos,<prefix>[,<rw>]` | **Experimental: will change or be removed without warning**Adds a Tencent Cloud Object Storage source. |
| `x-gha,<rw>]` | **Removed: This feature has been removed from vcpkg** |
| `x-az-universal,<organization>,<project>,<feed>[,<rw>]` | **Experimental: will change or be removed without warning**Use Universal Packages in Azure Artifacts as source. |
| `interactive` | Enables interactive credential management for NuGet (for debugging; requires `--debug` on the command line) |

The `<rw>` optional parameter for certain sources controls whether they will be consulted for downloading binaries (`read`)(default), whether on-demand builds will be uploaded to that remote (`write`), or both (`readwrite`).

## Providers

### AWS S3 provider

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

```
x-aws,<prefix>[,<rw>]
```

Add an AWS S3 source using the AWS CLI. **&lt;prefix&gt;** should start with `s3://` and end in a `/`.

```
x-aws-config,no-sign-request
```

Pass `--no-sign-request` to the AWS CLI.

### Azure Blob Storage provider

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

```
x-azblob,<baseuri>,<sas>[,<rw>]
```

Adds an Azure Blob Storage provider using Shared Access Signature validation. `<baseuri>` should include the container path.

#### Quickstart

First, you need to create an Azure Storage Account as well as a container. See the [Azure Storage Quick Start Documentation](/en-us/azure/storage/blobs/storage-quickstart-blobs-portal) for instructions.

Next, you will need to create a *Shared Access Signature* (SAS), which can be done from the storage account under *Settings* -&gt; *Shared Access Signature*. This SAS will need:

- Allowed services: **Blob**
- Allowed resource types: **Object**
- Allowed permissions: **Read** (if using `read`) or **Read, Create** (if using `write` or `readwrite`)

The blob endpoint plus the container must be passed as the `<baseuri>` and the generated SAS without the `?` prefix must be passed as the `<sas>`.

**Example:**

```
x-azblob,https://<storagename>.blob.core.windows.net/<containername>,sv=2019-12-12&ss=b&srt=o&sp=rcx&se=2020-12-31T06:20:36Z&st=2020-12-30T22:20:36Z&spr=https&sig=abcd,readwrite
```

vcpkg will attempt to avoid revealing the SAS during normal operations, however:

1. It will be printed in full if `--debug` is passed
2. It will be passed as a command line parameter to subprocesses, such as `curl.exe`

Azure Blob Storage includes a feature to remove cache entries that haven't been accessed in a given number of days which can be used to automatically manage the size of your binary cache. See [Data Lifecycle Management on Microsoft Docs](/en-us/azure/storage/blobs/lifecycle-management-overview) for more information, or look for *Data management* -&gt; *Lifecycle management* in the Azure Portal for your storage account.

### Azure Blob Storage with AzCopy

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

Important

You may need to set additional environment variables for the AzCopy executable to perform correctly. The [`azcopy env` command](https://github.com/Azure/azure-storage-azcopy/wiki/azcopy_env) displays the list of environment variables that affect the behavior of AzCopy.

```
x-azcopy,<baseuri>[,<rw>]
```

Adds a provider that uses the [AzCopy tool](/en-us/azure/storage/common/storage-use-azcopy-v10) to interact with an Azure Blob Storage container. The AzCopy tool supports [non-SAS-based authentication methods](https://github.com/Azure/azure-storage-azcopy/wiki/azcopy_login) like Microsoft Entra ID. To use SAS token authentication with AzCopy use the `x-azcopy-sas` provider.

We recommend setting the `AZCOPY_AUTO_LOGIN_TYPE` environment variable for use in non-interactive scenarios, for example, Continuous Integration. Otherwise, you need to preload your credentials for AzCopy before running any vcpkg commands using the [`azcopy login`](https://github.com/Azure/azure-storage-azcopy/wiki/azcopy_login) command.

The `<baseuri>` parameter must include the container path, default Azure Storage URLs usually follow the form: `https://<account name>.blob.core.windows.net/<container name>`.

### Azure Blob Storage with AzCopy using a SAS token

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

Important

You may need to set additional environment variables for the AzCopy executable to perform correctly. The [`azcopy env` command](https://github.com/Azure/azure-storage-azcopy/wiki/azcopy_env) displays the list of environment variables that affect the behavior of AzCopy.

```
x-azcopy-sas,<baseuri>,<sas>[,<rw>]
```

Adds a provider that uses the [AzCopy tool](/en-us/azure/storage/common/storage-use-azcopy-v10) to interact with an Azure Blob Storage container. This provider uses a SAS token authentication that is appended to every AzCopy request.

The `<baseuri>` parameter must include the container path, default Azure Storage URLs usually follow the form: `https://<account name>.blob.core.windows.net/<container name>`. The `<sas>` parameter must be a valid SAS token, read the `azblob` quickstart guide to learn how to generate a valid SAS token.

### Tencent Cloud Object Storage provider

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

```
x-cos,<prefix>[,<rw>]
```

Adds a COS source. `<prefix>` should start with `cos://` and end with `/`.

### Files provider

```
files,<absolute path>[,<rw>]
```

Stores zip-compressed archives at the path based on the binary caching ID.

### Google Cloud Storage provider

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

```
x-gcs,<prefix>[,<rw>]
```

Adds a Google Cloud Storage provider. `<prefix>` should start with `gs://` and end with `/`.

#### Quickstart

First, you need to create an Google Cloud Platform Account as well as a storage bucket ([GCS Quick Start](https://cloud.google.com/storage/docs/quickstart-gsutil)].

As part of this quickstart you would have configured the `gsutil` command-line tool to authenticate with Google Cloud. vcpkg will use this command-line tool, so make sure it is in your search path for executables.

Example 1 (using a bucket without a common prefix for the objects):

```
x-gcs,gs://<bucket-name>/,readwrite
```

Example 2 (using a bucket and a prefix for the objects):

```
x-gcs,gs://<bucket-name>/my-vcpkg-cache/maybe/with/many/slashes/,readwrite
x-gcs,gs://<bucket-name>/my-vcpkg-cache/maybe/with`,commas/too!/,readwrite
```

Commas (`,`) are valid as part of a object prefix in GCS. Remember to escape them in the vcpkg configuration, as shown in the previous example. GCS does not have folders (some of the GCS tools simulate folders). It is not necessary to create or otherwise manipulate the prefix used by your vcpkg cache.

### GitHub Actions cache

Caution

This section covers a feature that has been removed from vcpkg. The documentation for this feature is no longer maintained.

### Universal Packages in Azure Artifacts

Note

This section covers an experimental feature of vcpkg which may change or be removed at any time.

Warning

The `x-az-universal` provider is known to perform slowly with large numbers of binary packages. The vcpkg team recommends using a different backend like `x-azcopy` when possible.

```
x-az-universal,<organization>,<project>,<feed>[,<rw>]
```

Adds [Universal Packages](/en-us/azure/devops/artifacts/quickstarts/universal-packages) in Azure Artifacts as a provider.

#### Quickstart

First, you need to create Universal Packages feed. See the [Universal Packages quickstart](/en-us/azure/devops/artifacts/quickstarts/universal-packages) for instructions.

Next, you will need to install and authenticate to Azure CLI. See the [authenticate to Azure CLI guide](/en-us/cli/azure/authenticate-azure-cli) for instructions. vcpkg will use this command-line tool, so make sure it is in your search path for executables.

**Example:**

```
x-az-universal,organization_url,project_name,feed_name,readwrite
```

Provide the `project_name` parameter to make vcpkg download and publish Universal Packages to your feed at a project scope.

```
x-az-universal,organization_url,,feed_name,readwrite
```

Leave the `project_name` parameter empty to make vcpkg download and publish Universal Packages to your feed at an organization scope.

### HTTP provider

```
http,<url_template>[,<rw>[,<header>]]
```

Each binary caching operation is mapped to an HTTP verb:

- Download - `GET`
- Upload - `PUT`
- Check Existence - `HEAD`

#### URL Template

The template uses curly-brackets for variable expansion. You can use the variables 'name', 'version', 'sha' and 'triplet'. For example:

`https://cache.example.com/{name}/{version}/{sha}`

#### Header

Warning

This value may appear on the command line of external process calls, which may have security implications in your environment.

Authentication is supported by specifying an HTTP [Authorization Header](https://developer.mozilla.org/docs/Web/HTTP/Headers/Authorization). For example:

```
http,https://cache.example.com/{name}/{version}/{sha},readwrite,Authorization: Bearer BearerTokenValue
```

### NuGet provider

Add a NuGet server with the `-Source` NuGet CLI parameter:

```
nuget,<uri>[,<rw>]
```

Use a NuGet config file with the `-Config` NuGet CLI parameter:

```
nugetconfig,<path>[,<rw>]
```

Configure the timeout for NuGet sources:

```
nugettimeout,<seconds>
```

Config files must define a `defaultPushSource` to support writing packages back to the feed.

#### Credentials

Many NuGet servers require additional credentials to access. The most flexible way to supply credentials is via the `nugetconfig` source with a custom `nuget.config` file. See [Consuming packages from authenticated feeds](/en-us/nuget/consume-packages/consuming-packages-authenticated-feeds) for more information.

However, it is still possible to authenticate against many servers using NuGet's built-in credential providers or via customizing your environment's default `nuget.config`. The default config can be extended via nuget client calls such as:

```bash
nuget sources add -Name MyRemote -Source https://... -Username $user -Password $pass
```

and then passed to vcpkg via `nuget,MyRemote,readwrite`. You can get a path to the precise copy of NuGet used by vcpkg by running `vcpkg fetch nuget`, which will report something like:

```bash
$ vcpkg fetch nuget
/vcpkg/downloads/tools/nuget-5.5.1-linux/nuget.exe
```

Non-Windows users will need to call this through mono via `mono /path/to/nuget.exe sources add ...`.

Note

NuGet configuration files are hierarchical. If a repository-level `nuget.config` contains `<clear />` under `<packageSources>`, it can remove package sources inherited from the user-level configuration. This may cause an authenticated binary cache configured with `nuget sources add` to become unavailable to vcpkg, resulting in authentication failures such as `401 (Unauthorized)` even though adding the source itself succeeded. Make sure the binary-cache source remains present in the effective NuGet configuration, either by removing an unnecessary `<clear />` or by explicitly adding the authenticated source to the applicable `nuget.config`.

### `metadata.repository`

The `nuget` and `nugetconfig` source providers respect certain environment variables while generating nuget packages. The `metadata.repository` field of any packages will be generated as:

```xml
    <repository type="git" url="${VCPKG_NUGET_REPOSITORY}"/>
```

or

```xml
    <repository type="git"
                url="${GITHUB_SERVER_URL}/${GITHUB_REPOSITORY}.git"
                branch="${GITHUB_REF}"
                commit="${GITHUB_SHA}"/>
```

if the appropriate environment variables are defined and non-empty. This is specifically used to associate packages in GitHub Packages with the *building* project and not intended to associate with the original package sources.

#### NuGet Cache

NuGet's user-wide cache is not used by default. To use it for every nuget-based source, set the [environment variable](../users/config-environment#vcpkg_use_nuget_cache)`VCPKG_USE_NUGET_CACHE` to `true` (case-insensitive) or `1`.

## Provider Examples

If your CI system of choice is not listed, you are welcome to submit a PR to add it!

### GitHub Packages

To use vcpkg with GitHub Packages, it is recommended to use the NuGet provider.

Note

**2020-09-21**: GitHub's hosted agents come with an older, pre-installed copy of vcpkg on the path that does not support the latest binary caching. This means that direct calls to `bootstrap-vcpkg` or `vcpkg` without a path prefix may call an unintended vcpkg instance. If you want to use your own copy of vcpkg, the following two steps to avoid issues if you want to use your own copy of vcpkg:

1. Run the equivalent of `rm -rf "$VCPKG_INSTALLATION_ROOT"` using `shell: 'bash'`.
2. Always call `vcpkg` and `bootstrap-vcpkg` with a path prefix, such as `./vcpkg`, `vcpkg/vcpkg`, `.\bootstrap-vcpkg.bat`, etc.

```yaml
# actions.yaml
#
# In this example, vcpkg has been added as a submodule (`git submodule add https://github.com/Microsoft/vcpkg`).
env:
  VCPKG_BINARY_SOURCES: 'clear;nuget,GitHub,readwrite'

matrix:
  os: ['windows-2019', 'ubuntu-20.04']
  include:
    - os: 'windows-2019'
      triplet: 'x86-windows'
      mono: ''
    - os: 'ubuntu-20.04'
      triplet: 'x64-linux'
      # To run `nuget.exe` on non-Windows platforms, `mono` must be used.
      mono: 'mono'

steps:
  # This step assumes `vcpkg` has been bootstrapped (run `./vcpkg/bootstrap-vcpkg`)
  - name: 'Setup NuGet Credentials'
    shell: 'bash'
    # Replace <OWNER> with your organization name
    run: |
      ${{ matrix.mono }} `./vcpkg/vcpkg fetch nuget | tail -n 1` \
        sources add \
        -source "https://nuget.pkg.github.com/<OWNER>/index.json" \
        -storepasswordincleartext \
        -name "GitHub" \
        -username "<OWNER>" \
        -password "${{ secrets.GITHUB_TOKEN }}"
      ${{ matrix.mono }} `./vcpkg/vcpkg fetch nuget | tail -n 1` \
        setapikey "${{ secrets.GITHUB_TOKEN }}" \
        -source "https://nuget.pkg.github.com/<OWNER>/index.json"

  # Omit this step if you're using manifests
  - name: 'vcpkg package restore'
    shell: 'bash'
    run: >
      ./vcpkg/vcpkg install sqlite3 cpprestsdk --triplet ${{ matrix.triplet }}
```

If you're using [manifests](../concepts/manifest-mode), you can omit the `vcpkg package restore` step: it will be run automatically as part of your build.

See the [GitHub Packages' NuGet documentation](https://docs.github.com/packages/using-github-packages-with-your-projects-ecosystem/configuring-dotnet-cli-for-use-with-github-packages) for more information.

### Azure DevOps Artifacts

To use vcpkg with Azure DevOps Artifacts, it is recommended to use the NuGet provider.

First, ensure Artifacts has been enabled on your DevOps account. An Administrator can enable this through *Project Settings* -&gt; *General* -&gt; *Overview* -&gt; *Azure DevOps Services* &gt; *Artifacts*.

Next, create a feed for your project. Your feed URL will be an `https://` link ending with `/nuget/v3/index.json`. For more information, see the [Azure DevOps Artifacts Documentation](/en-us/azure/devops/artifacts/get-started-nuget).

#### Using the feed from a pipeline

```yaml
# azure-pipelines.yaml
variables:
- name: VCPKG_BINARY_SOURCES
  value: 'clear;nuget,<FEED_URL>,readwrite'

steps:
# Remember to add this task to allow vcpkg to upload archives via NuGet
- task: NuGetAuthenticate@0
```

If you are using custom agents with a non-Windows OS, you will need to install Mono to run `nuget.exe` (`apt install mono-complete`, `brew install mono`, etc).

#### Using the feed locally

```powershell
# On Windows Powershell
PS> & $(vcpkg fetch nuget | select -last 1) sources add `
  -name ADO `
  -Source https://pkgs.dev.azure.com/$ORG/_packaging/$FEEDNAME/nuget/v3/index.json `
  -Username $USERNAME `
  -Password $PAT
PS> $env:VCPKG_BINARY_SOURCES="nuget,ADO,readwrite"
```

```bash
# On Linux or OSX
$ mono `vcpkg fetch nuget | tail -n1` sources add \
  -name ADO \
  -Source https://pkgs.dev.azure.com/$ORG/_packaging/$FEEDNAME/nuget/v3/index.json \
  -Username $USERNAME \
  -Password $PAT
$ export VCPKG_BINARY_SOURCES="nuget,ADO,readwrite"
```

Use a Personal Access Token (PAT) as the password for maximum security. You can generate a PAT in *User Settings* -&gt; *Personal Access Tokens* or `https://dev.azure.com/<ORG>/_usersSettings/tokens`.

## ABI Hash

Note

Information on the ABI Hash is provided as an implementation note and will change without notice.

For every build, vcpkg calculates an *ABI Hash* to determine equivalence. If two builds have the same ABI Hash, vcpkg will consider them identical and reuse the binaries across projects and machines.

The ABI Hash considers:

- Every file in the port directory
- The triplet file contents and name
- The C++ compiler executable file
- The C compiler executable file
- The set of [features](../concepts/features) selected
- The ABI Hash of each dependency
- All helper functions referenced by `portfile.cmake` (heuristic)
- The version of CMake used
- The version of PowerShell used (Windows)
- The contents of any environment variables listed in [`VCPKG_ENV_PASSTHROUGH`](../users/triplets#vcpkg_env_passthrough)
- The toolchain file's textual contents ([`VCPKG_CHAINLOAD_TOOLCHAIN_FILE`](../users/triplets#vcpkg_chainload_toolchain_file))
- The GRDK toolkit (only when targeting the Xbox platform)

Despite this extensive list, it is possible to defeat the cache and introduce nondeterminism. If you have additional details that you need to track for your environment, you can generate a triplet file with your additional information in a comment. That additional information will be included in the ABI Hash and ensure a unique universe of binaries.

Files named `.DS_Store` are not considered for the ABI hash.

The calculated ABI Hashes are stored in each package and in the current installed directory at `/share/<port>/vcpkg_abi_info.txt` for inspection.

### Example ABI Hash of zlib

Enable [debug output](../users/binarycaching-troubleshooting#debug-output) to print the full Application Binary Interface (ABI) hash of a pacakge. For zlib:

```
[DEBUG] Trying to hash <path>\buildtrees\zlib\x86-windows.vcpkg_abi_info.txt
[DEBUG] <path>\buildtrees\zlib\x86-windows.vcpkg_abi_info.txt has hash bb1c96759ac96102b4b18215db138daedd3eb16c2cd3302ae7bffab2b643eb87
```

The ABI hash`bb1c96759ac96102b4b18215db138daedd3eb16c2cd3302ae7bffab2b643eb87` for package zlib is constructed by hashing all the possible relevant information to distinguish binary packages.

The version of your compiler is part of the ABI hash, and is calculated below:

```
[DEBUG] -- The C compiler identification is MSVC 19.36.32538.0
[DEBUG] -- The CXX compiler identification is MSVC 19.36.32538.0
[DEBUG] #COMPILER_HASH#f5d02a6542664cfbd4a38db478133cbb1a18f315
```

Relevant files, compiler and tool version information are hashed to compute the final ABI hash:

```
[DEBUG] <abientries for zlib:x86-windows>
[DEBUG]   0001-Prevent-invalid-inclusions-when-HAVE_-is-set-to-0.patch|750b9542cb55e6328cca01d3ca997f1373b9530afa95e04213168676936e7bfa
[DEBUG]   0002-skip-building-examples.patch|835ddecfed752e0f49be9b0f8ff7ba76541cb0a150044327316e22ca84f8d0c2
[DEBUG]   0003-build-static-or-shared-not-both.patch|d6026271dcb3d8fc74b41e235620ae31576a798e77aa411c3af8cd9e948c02b1
[DEBUG]   0004-android-and-mingw-fixes.patch|37a43eddbcb1b7dde49e7659ae895dfd0ff1df66666c1371ba7d5bfc49d8b438
[DEBUG]   cmake|3.26.2
[DEBUG]   features|core
[DEBUG]   portfile.cmake|ac63047b644fa758860dd7ba48ff9a13b058c6f240b8e8d675b8fbba035976be
[DEBUG]   ports.cmake|5a8e00cedff0c898b1f90f7d129329d0288801bc9056562b039698caf31ff3f3
[DEBUG]   post_build_checks|2
[DEBUG]   powershell|7.3.6
[DEBUG]   triplet|x86-windows
[DEBUG]   triplet_abi|3e71dd1d4afa622894ae367adbbb1ecbd42c57c51428a86b675fa1c8cad3a581-36b818778ba6f2c16962495caedb9a7b221d5be4c60de1cd3060f549319a9931-f5d02a6542664cfbd4a38db478133cbb1a18f315
[DEBUG]   usage|be22662327df993eebc437495add75acb365ab18d37c7e5de735d4ea4f5d3083
[DEBUG]   vcpkg-cmake|1b3dac4b9b0bcbef227c954b495174863feebe3900b2a6bdef0cd1cf04ca1213
[DEBUG]   vcpkg-cmake-wrapper.cmake|5d49ef2ee6448479c2aad0e5f732e2676eaba0411860f9bebabe6002d66f57d1
[DEBUG]   vcpkg.json|bc94e2540efabe36130a806381a001c57194e7de67454ab7ff1e30aa15e6ce23
[DEBUG]   vcpkg_copy_pdbs|d57e4f196c82dc562a9968c6155073094513c31e2de475694143d3aa47954b1c
[DEBUG]   vcpkg_fixup_pkgconfig|588d833ff057d3ca99c14616c7ecfb5948b5e2a9e4fc02517dceb8b803473457
[DEBUG]   vcpkg_from_git|8f27bff0d01c6d15a3e691758df52bfbb0b1b929da45c4ebba02ef76b54b1881
[DEBUG]   vcpkg_from_github|b743742296a114ea1b18ae99672e02f142c4eb2bef7f57d36c038bedbfb0502f
[DEBUG]   vcpkg_replace_string|d43c8699ce27e25d47367c970d1c546f6bc36b6df8fb0be0c3986eb5830bd4f1
[DEBUG] </abientries>
```

Note

The `triplet_abi` entry contains three hashes: the hash of the file content of the `x86-windows` triplet, the `windows.cmake` toolchain, and the compiler hash. These hashes would change if you decided to target a different platform.
