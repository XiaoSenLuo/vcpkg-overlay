# The specs file is generated for the install tree and nothing is written into
# the compiler installation, so picolibc installs like any other port.

if(NOT VCPKG_CHAINLOAD_TOOLCHAIN_FILE MATCHES "arm-none-eabi")
    message(FATAL_ERROR "picolibc needs a triplet that chains the arm-none-eabi-gcc toolchain, such as arm-neon-baremetal")
endif()

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO picolibc/picolibc
    REF 2ae376c6cdf4fef90ca2388ecf7a07457fa63cff # 1.8.12
    SHA512 59018428869229f750b75361fd7c9a75cea20f1932b025c43e1d9b647aad4587fe23d9dd5d3e5a36076cc0c0c3f7c7e0867618331962babfeb54722a51bf99ba
    HEAD_REF main
)

# Meson 1.12 interprets paths such as the install prefix with the rules of the
# target system, and a bare-metal target makes Windows drive-letter paths
# invalid there. Meson 1.9.1 (and 1.9.0, 1.8.x) resolves them on the host as
# before, so the port pins its own copy instead of the vcpkg-tool-meson one.
vcpkg_download_distfile(MESON_ARCHIVE
    URLS "https://github.com/mesonbuild/meson/releases/download/1.9.1/meson-1.9.1.tar.gz"
    SHA512 e5a167ff035f1494d6b1df7d3bf6feb37aa6421222fd27bfbebb36de4c7c3083e327679b82b7d9d3d4a2cc4dc2a3babb7cbf03358e4a2784d47eb34502014a1c
    FILENAME meson-1.9.1.tar.gz
)
set(MESON_SOURCE_DIR "${CURRENT_BUILDTREES_DIR}/meson-1.9.1")
file(REMOVE_RECURSE "${MESON_SOURCE_DIR}")
file(MAKE_DIRECTORY "${MESON_SOURCE_DIR}")
vcpkg_execute_in_download_mode(
    COMMAND "${CMAKE_COMMAND}" -E tar xzf "${MESON_ARCHIVE}"
    WORKING_DIRECTORY "${MESON_SOURCE_DIR}"
)
vcpkg_find_acquire_program(PYTHON3)
set(MESON "${PYTHON3}" -I "${MESON_SOURCE_DIR}/meson-1.9.1/meson.py")

# Every feature of this port is a boolean meson option of the same name.
vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        assert-verbose            assert-verbose
        atomic-ungetc             atomic-ungetc
        crt-runtime-size          crt-runtime-size
        enable-malloc             enable-malloc
        fast-bufio                fast-bufio
        fast-strcmp               fast-strcmp
        fstat-bufsiz              fstat-bufsiz
        have-fcntl                have-fcntl
        initfini                  initfini
        initfini-array            initfini-array
        io-c99-formats            io-c99-formats
        io-float-exact            io-float-exact
        io-long-double            io-long-double
        io-long-long              io-long-long
        io-pos-args               io-pos-args
        io-percent-b              io-percent-b
        io-wchar                  io-wchar
        libdl                     libdl
        malloc-clear-freed        malloc-clear-freed
        malloc-error-abort        malloc-error-abort
        mb-capable                mb-capable
        mb-extended-charsets      mb-extended-charsets
        minimal-io-long-long      minimal-io-long-long
        multilib                  multilib
        newlib-global-errno       newlib-global-errno
        picocrt                   picocrt
        picocrt-enable-mmu        picocrt-enable-mmu
        picocrt-lib               picocrt-lib
        posix-console             posix-console
        printf-aliases            printf-aliases
        printf-percent-n          printf-percent-n
        printf-small-ultoa        printf-small-ultoa
        semihost                  semihost
        single-thread             single-thread
        stdio-exit-flush          stdio-exit-flush
        stdio-locking             stdio-locking
        thread-local-storage-api  thread-local-storage-api
        want-math-errno           want-math-errno
)
# vcpkg_check_features emits ON/OFF, but meson only accepts true/false
string(REPLACE "=ON" "=true" FEATURE_OPTIONS "${FEATURE_OPTIONS}")
string(REPLACE "=OFF" "=false" FEATURE_OPTIONS "${FEATURE_OPTIONS}")

set(OPTIONS -Dtests=false -Dspecsdir=lib)

# The multilib set can be narrowed from the triplet file: set
# VCPKG_PICOLIBC_MULTILIB_LIST and/or VCPKG_PICOLIBC_MULTILIB_EXCLUDE as CMake
# lists of multilib directory names as printed by
# "arm-none-eabi-gcc --print-multi-lib" (exclude matches substrings).
if(DEFINED VCPKG_PICOLIBC_MULTILIB_LIST AND NOT VCPKG_PICOLIBC_MULTILIB_LIST STREQUAL "")
    list(JOIN VCPKG_PICOLIBC_MULTILIB_LIST "," _multilib_list)
    list(APPEND OPTIONS "-Dmultilib-list=${_multilib_list}")
endif()
if(DEFINED VCPKG_PICOLIBC_MULTILIB_EXCLUDE AND NOT VCPKG_PICOLIBC_MULTILIB_EXCLUDE STREQUAL "")
    list(JOIN VCPKG_PICOLIBC_MULTILIB_EXCLUDE "," _multilib_exclude)
    list(APPEND OPTIONS "-Dmultilib-exclude=${_multilib_exclude}")
endif()

vcpkg_configure_meson(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        ${FEATURE_OPTIONS}
        ${OPTIONS}
)
vcpkg_install_meson()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING.picolibc")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/picolibcConfig.cmake" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
