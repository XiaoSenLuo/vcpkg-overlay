# bootgen only ships a Linux Makefile; its Windows build relies on Visual
# Studio projects that are not published. This port drives the upstream
# sources with its own CMakeLists.txt instead.

if(VCPKG_CROSSCOMPILING)
    message(FATAL_ERROR "This is a host only port!")
endif()

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO Xilinx/bootgen
    REF 0e336a00dcff5842648f4a1e9f919abf7c960d97 # xilinx_v2025.2
    SHA512 59dbcc7a8a5d8730a848d3dd2688ef054bcf2dc4dd968561df7f66d4426f6e8efc538b31513b6e339c724555fb33533d276327516909a73dcb2e3bc130454566
    HEAD_REF master
    PATCHES
        patches/0001-drop-applink-include.patch
        patches/0002-include-stdio-in-hss-param.patch
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/hss_thread_single.c" DESTINATION "${SOURCE_PATH}/lms-hash-sigs")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)
vcpkg_cmake_install()

# A dynamically linked exe ships the OpenSSL DLLs it needs next to itself.
if(VCPKG_TARGET_IS_WINDOWS AND VCPKG_LIBRARY_LINKAGE STREQUAL "dynamic")
    vcpkg_copy_tool_dependencies("${CURRENT_PACKAGES_DIR}/tools/${PORT}")
    vcpkg_copy_tool_dependencies("${CURRENT_PACKAGES_DIR}/debug/tools/${PORT}")
endif()

set(VCPKG_POLICY_EMPTY_INCLUDE_FOLDER enabled)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE" "${SOURCE_PATH}/lms-hash-sigs/license.txt")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

# Smoke test: the tool must start, which also proves that a dynamically linked
# build finds its OpenSSL libraries.
if(VCPKG_TARGET_IS_LINUX AND VCPKG_LIBRARY_LINKAGE STREQUAL "dynamic")
    set(ENV{LD_LIBRARY_PATH} "${CURRENT_INSTALLED_DIR}/lib${VCPKG_HOST_PATH_SEPARATOR}$ENV{LD_LIBRARY_PATH}")
endif()
vcpkg_execute_required_process(
    COMMAND "${CURRENT_PACKAGES_DIR}/tools/${PORT}/bootgen${VCPKG_TARGET_EXECUTABLE_SUFFIX}" -help
    WORKING_DIRECTORY "${CURRENT_BUILDTREES_DIR}"
    LOGNAME smoke-test-${TARGET_TRIPLET}
)
