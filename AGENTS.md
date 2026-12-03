# vcpkg repository instructions

## Port patches

- Create or refresh patch files with `git diff --output=<patch-file> ...`, not shell output redirection. This preserves exact line endings, including CRLF bytes in patch hunks.

## Exported targets

- Ports that provide their own CMakeLists.txt and export CMake targets MUST name those targets inside the `unofficial::` namespace (vcpkg convention for non-upstream ports). Hard rule. Current exports:
  - cmsis-6 → `unofficial::cmsis-6::core`
  - cmsis-st-f4 → `unofficial::st::cmsis::f4`
  - cmsis-st-g0 → `unofficial::st::cmsis::g0`
  - st-hal-f4 → `unofficial::st::hal::f4`
  - st-hal-g0 → `unofficial::st::hal::g0`
  - picolibc → `unofficial::picolibc`
