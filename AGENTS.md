# vcpkg repository instructions

## Port patches

- Create or refresh patch files with `git diff --output=<patch-file> ...`, not shell output redirection. This preserves exact line endings, including CRLF bytes in patch hunks.

See also [patching](docs\produce-package\patching-example.md)

## Exported targets

- Ports that provide their own CMakeLists.txt and export CMake targets MUST name those targets inside the `unofficial::` namespace (vcpkg convention for non-upstream ports). Hard rule. Current exports:
  - cmsis-6 → `unofficial::cmsis-6::core`
  - cmsis-st-f4 → `unofficial::st::cmsis::f4`
  - cmsis-st-g0 → `unofficial::st::cmsis::g0`
  - st-hal-f4 → `unofficial::st::hal::f4`
  - st-hal-g0 → `unofficial::st::hal::g0`
  - picolibc → `unofficial::picolibc`
  - cmock → `unofficial::cmock::cmock`

## Host tools installed by other ports

- Reference a tool installed by a tool port (e.g. `vcpkg-tool-ruby`) by its canonical fixed path, the same contract official ports use for glib's or protobuf's tools: `${CURRENT_HOST_INSTALLED_DIR}/tools/<name>/<tool>${VCPKG_HOST_EXECUTABLE_SUFFIX}`. Hard rule: no globbing for it.
- Version selection is the dependency resolver's job (one version per installed tree), never the filesystem's: tool ports MUST NOT version their `tools/` directory names, and consumers MUST NOT glob `tools/<name>-*`.
- Launcher scripts that are not exes do not take `VCPKG_HOST_EXECUTABLE_SUFFIX` (RubyInstaller ships `gem.cmd`, not `gem.exe`).
- Consumer-side package configs locate such tools with `find_program()` hints over `${VCPKG_INSTALLED_DIR}/*/tools/<name>/bin`, overridable through an explicit variable.

## Formatting

- After a port is written and passes its tests, run `formatter.ps1` once to format the new files.
