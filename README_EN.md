# vcpkg-overlay

This repository extends [vcpkg](https://github.com/microsoft/vcpkg): it provides
user-defined ports, toolchains and triplets, together with three functionally
identical deploy scripts (bash / batch / PowerShell) that deploy everything into
any vcpkg installation root in one shot, and can fully undo the deployment with
`--restore`.

## Repository Layout

```
ports/                          Custom ports (overlay ports)
├── bootgen                     AMD/Xilinx Bootgen (SoC boot image generator, host tool)
├── cmsis-6                     Arm CMSIS-Core 6 (Cortex-M/A/R core headers + GIC IRQ
│                               controller static library, CPU auto-inference)
├── cmsis-st-f4                 ST STM32F4 CMSIS device layer (device headers +
│                               system/startup templates, optional with-system/
│                               with-startup static libraries)
├── st-hal-f4                   ST STM32F4 HAL drivers (one static library per
│                               cmsis-st-f4 series feature, stm32f4xx_hal_conf.h
│                               owned by the application)
├── cmsis-st-g0                 ST STM32G0 CMSIS device layer (device headers +
│                               system/startup templates, optional with-system/
│                               with-startup static library)
├── st-hal-g0                   ST STM32G0 HAL drivers (one static library per
│                               cmsis-st-g0 series feature, stm32g0xx_hal_conf.h
│                               owned by the application)
├── ck                          C99 concurrency primitives / lock-free data structures
├── corrosion                   Rust <-> CMake integration module
├── cppcommon                   Common C++ utility library
├── cppserver                   Async C++ networking library on Asio/OpenSSL
├── poco                        POCO C++ libraries (patched port)
├── picolibc                    picolibc bare-metal C library (arm-none-eabi,
│                               multilib, with CMake export target)
├── slint                       Slint C++ GUI runtime
├── vcpkg-cargo                 Cargo build helper port (vcpkg_cargo_* functions)
├── vcpkg-tool-rust             Rust toolchain port (rustc/cargo/std -> tools/rust)
├── zenoh-c                     Zenoh C API
└── zenoh-cpp                   Zenoh C++ API (header-only)
toolchains/
├── amd-linux.cmake             Cross-compilation toolchain for Linux on AMD targets
│                               (arm/x86/x64/arm64/riscv64, supports Yocto
│                               OECORE_NATIVE_SYSROOT)
└── arm-none-eabi-gcc.cmake     arm-none-eabi bare-metal cross toolchain (core selected
                                via ARM_NONE_EABI_CPU/FPU/FLOAT_ABI, ships a Meson
                                cross fragment)
triplets/community/
├── arm-amd-linux.cmake         ARM Linux triplet (static libraries)
├── arm-amd-linux-dynamic.cmake ARM Linux triplet (dynamic libraries)
└── arm-neon-baremetal.cmake    arm-none-eabi bare-metal triplet (chains
                                arm-none-eabi-gcc.cmake)
scripts/
├── generateRustSha.py          Maintenance tool for Rust distribution SHA512 hashes
└── gersemi-extension.py        gersemi extension: one feature/switch pair per
                                line in vcpkg_check_features FEATURES
tmp/                            Tests (see "Tests" below)
deploy-overlay.sh               Deploy script (Linux / macOS, bash)
deploy-overlay.bat              Deploy script (Windows, cmd)
deploy-overlay.ps1              Deploy script (Windows, PowerShell)
formatter.ps1                   Formatter (gersemi for CMake, jq for vcpkg
│                               manifest JSON, skips tmp/, test/)
```

## Deploy and Restore

The three scripts implement the same functionality; pick whichever matches your
shell.

### Usage

```sh
# Linux / macOS
./deploy-overlay.sh --vcpkg-root <path> [--restore]
```

```bat
:: Windows (cmd)
deploy-overlay.bat --vcpkg-root <path> [--restore]
```

```powershell
# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File deploy-overlay.ps1 --vcpkg-root <path> [--restore]
```

### Options

| Option | Description |
| --- | --- |
| `--vcpkg-root <path>` | vcpkg installation root (required). When omitted the script exits with an error asking you to install vcpkg first; the directory must contain `scripts/toolchains`, otherwise it is rejected as a valid vcpkg root |
| `--restore` | Restore mode: deletes every file copied during deployment, renames `*.origin` back to the original file names, and removes directories that became empty |
| `-h` / `--help` | Show help |

### What Gets Deployed

| Repository directory | Deployed to |
| --- | --- |
| `ports/` | `<vcpkg-root>/overlay/ports` |
| `toolchains/` | `<vcpkg-root>/scripts/toolchains` |
| `triplets/` | `<vcpkg-root>/triplets` |

Directories are merged recursively; existing unrelated content in the target is
left untouched (e.g. the community triplets already present in
`triplets/community/` stay as they are).

### Name-Conflict Handling

- When a deployed file collides with an existing one, the original file is first
  renamed to `<file-name>.origin`, then the new file is written;
- `--restore` deletes the copied files and renames `<file-name>.origin` back to
  `<file-name>`;
- Safety guard: if `*.origin` backups from a previous deployment are still
  present (i.e. the previous deployment was never restored, and redeploying
  would mistake the second-generation copies for originals), the script refuses
  to deploy and asks you to run `--restore` first.

### Exit Codes

| Code | Meaning |
| --- | --- |
| `0` | Success |
| `1` | `--vcpkg-root` not specified, invalid vcpkg root, unrestored previous deployment detected, copy/delete failure |
| `2` | Bad arguments (unknown option, missing value for `--vcpkg-root`) |

## Using vcpkg After Deployment

```sh
# Install from the overlay ports (classic mode)
vcpkg install zenoh-cpp --overlay-ports=<vcpkg-root>/overlay/ports

# Use a custom triplet (deployed to <vcpkg-root>/triplets/community, visible to
# vcpkg automatically). The triplet locates the toolchain through the VCPKG_ROOT
# environment variable and chainloads
# <VCPKG_ROOT>/scripts/toolchains/amd-linux.cmake automatically.
export VCPKG_ROOT=/path/to/vcpkg
vcpkg install ck:arm-amd-linux --overlay-ports=$VCPKG_ROOT/overlay/ports
```

In manifest mode, point `"overlay-ports"` in `vcpkg-configuration.json` at
`<vcpkg-root>/overlay/ports` for the same effect.

## Tests

```sh
# Cross-validation matrix for the deploy scripts: {sh, bat, ps1} deploy x
# {sh, bat, ps1} restore, 9 combinations in total. Each cell verifies the
# deployed content, the preserved *.origin originals, and that the tree is
# byte-identical to its pre-deploy state after restore.
./tmp/cross-test.sh <vcpkg-root>

# zenoh-cpp end-to-end test (install -> build -> run a pub/sub round trip)
./tmp/run-test.sh                                             # Linux / macOS
powershell -ExecutionPolicy Bypass -File tmp/run-test.ps1     # Windows

# bootgen end-to-end test (manifest install -> run bootgen -> byte-compare with
# the image built by the reference bootgen)
powershell -ExecutionPolicy Bypass -File tmp/bootgen/sample/run-test.ps1   # Windows
VCPKG_ROOT=<vcpkg-root> ./tmp/bootgen/sample/run-test.sh                   # Linux (run the Windows script first: it provides the reference image)

# picolibc end-to-end test (manifest install -> pico-hello linked against
# picolibc -> QEMU run on cortex-m4 / cortex-m4f; requires arm-none-eabi-gcc
# and qemu-system-arm on PATH)
powershell -ExecutionPolicy Bypass -File tmp/picolibc/sample/run-test.ps1   # Windows

# cmsis-6 end-to-end test (manifest install -> pico-hello using the CMSIS-Core
# A-profile headers + GIC irq_ctrl static library -> QEMU run on vexpress-a9)
powershell -ExecutionPolicy Bypass -File tmp/cmsis/sample/run-test.ps1      # Windows

# cmsis-st-f4 end-to-end test (stm32f407xx manifest feature -> device headers +
# system/startup templates -> QEMU run on mps2-an386)
powershell -ExecutionPolicy Bypass -File tmp/st-cmsis-f4/sample/run-test.ps1   # Windows

# st-hal-f4 end-to-end test (cmsis-st-f4 series feature -> HAL static library ->
# QEMU run on mps2-an386)
powershell -ExecutionPolicy Bypass -File tmp/st-hal-f4/sample/run-test.ps1     # Windows

# cmsis-st-g0 end-to-end test (stm32g071xx feature -> device headers +
# startup/system static library -> QEMU run on microbit, cortex-m0 as the
# M0+ stand-in)
powershell -ExecutionPolicy Bypass -File tmp/st-cmsis-g0/sample/run-test.ps1   # Windows

# st-hal-g0 end-to-end test (cmsis-st-g0 series feature -> HAL static library ->
# QEMU run on microbit)
powershell -ExecutionPolicy Bypass -File tmp/st-hal-g0/sample/run-test.ps1     # Windows
```

The remaining test projects (`tmp/zenoh-demo`, `tmp/slint-demo`,
`tmp/cargo-smoke`) are driven by the scripts above or by the instructions in
their own directories.

## SHA512 Maintenance Tool

The hash table of official Rust distribution archives referenced by the
`vcpkg-tool-rust` port is maintained with `scripts/generateRustSha.py`:

```sh
python scripts/generateRustSha.py --version 1.98.1 --std        # rust-std archives
python scripts/generateRustSha.py --version 1.98.1 --toolchain  # host toolchain archives
```

## License

[MIT](LICENSE)
