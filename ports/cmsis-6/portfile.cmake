# CMSIS_6 has no build system of its own for CMSIS-Core; this port drives the
# upstream sources with its own CMakeLists.txt instead.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO ARM-software/CMSIS_6
    REF af1b110e46a1720349f6f125e386e126767699bd # v6.4.0
    SHA512
        ef9f07dd9c2537450a42ce2551cb7a63571b4197dba707e9a0a81b7a2deb4e167c29edea78a7383ff1886fe775bed964f802e0cbc1fa4832202ca8976f7c92af
    HEAD_REF main
)

file(
    COPY
        "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt"
        "${CMAKE_CURRENT_LIST_DIR}/cmsis-6Config.cmake"
        "${CMAKE_CURRENT_LIST_DIR}/cmsis_gic_device.h"
    DESTINATION "${SOURCE_PATH}"
)

# The A-profile core and floating-point ABI for irq_ctrl_gic.c come from the
# environment the consumer set (ARM_NONE_EABI_CPU/FPU/FLOAT_ABI, passed
# through by the triplet) so the library's calling convention matches the
# application.
set(CMSIS_CPU_OPTIONS "")
if(DEFINED ENV{ARM_NONE_EABI_CPU} AND NOT "$ENV{ARM_NONE_EABI_CPU}" STREQUAL "")
    list(APPEND CMSIS_CPU_OPTIONS "-DCMSIS_CPU=$ENV{ARM_NONE_EABI_CPU}")
endif()
if(DEFINED ENV{ARM_NONE_EABI_FPU} AND NOT "$ENV{ARM_NONE_EABI_FPU}" STREQUAL "")
    list(APPEND CMSIS_CPU_OPTIONS "-DCMSIS_FPU=$ENV{ARM_NONE_EABI_FPU}")
endif()
if(DEFINED ENV{ARM_NONE_EABI_FLOAT_ABI} AND NOT "$ENV{ARM_NONE_EABI_FLOAT_ABI}" STREQUAL "")
    list(APPEND CMSIS_CPU_OPTIONS "-DCMSIS_FLOAT_ABI=$ENV{ARM_NONE_EABI_FLOAT_ABI}")
endif()

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${CMSIS_CPU_OPTIONS})
vcpkg_cmake_install()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/cmsis-6Config.cmake" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
