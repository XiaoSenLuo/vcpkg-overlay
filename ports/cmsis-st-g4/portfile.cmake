# cmsis-device-g4 has no build system of its own; this port installs the
# CMSIS device headers and the system/startup template sources with its own
# CMakeLists.txt. The series feature selected in the manifest (stm32g474xx
# etc.) becomes an INTERFACE compile definition (-DSTM32G474xx) on the
# unofficial::st::cmsis::g4 target, which is picked up by the HAL library build
# (st-hal-g4) and by applications. The optional with-system / with-startup
# features compile the selected series' templates into one static library
# (libcmsis-st-g4.a), which unofficial::st::cmsis::g4 then exports in place of
# the header-only interface.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/cmsis-device-g4
    REF 25664ddc3a7624ae9627ae8c4c672073dc5b2539 # v1.2.6
    SHA512
        b66eb33db692b16bdd9af947223b6b4774a47662050021d4578591d5a343447e7892b9d4f7b613bcd6d808f646a98f49333941835f82e73cdef6d32e36b43146
    HEAD_REF master
)

# FEATURES holds the port's active features (VCPKG_MANIFEST_FEATURES is a
# consumer-side toolchain variable and is empty in portfiles). Each series
# feature maps to its exact ST device macro — ST keeps the package placeholder
# 'x' lowercase (STM32G474xx, ...), so the macro names are spelled out instead
# of being derived from the feature name.
vcpkg_check_features(
    OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        stm32g411xb STM32G411xB
        stm32g411xc STM32G411xC
        stm32g414xx STM32G414xx
        stm32g431xx STM32G431xx
        stm32g441xx STM32G441xx
        stm32g471xx STM32G471xx
        stm32g473xx STM32G473xx
        stm32g483xx STM32G483xx
        stm32g474xx STM32G474xx
        stm32g484xx STM32G484xx
        stm32g491xx STM32G491xx
        stm32g4a1xx STM32G4A1xx
        stm32gbk1cb STM32GBK1CB
        with-startup WITH_STARTUP
        with-system WITH_SYSTEM
)

set(ST_CMSIS_OPTIONS "${FEATURE_OPTIONS}")

if(DEFINED ARM_NONE_EABI_CPU AND NOT "ARM_NONE_EABI_CPU" STREQUAL "")
    if(NOT "${ARM_NONE_EABI_CPU}" STREQUAL "cortex-m4")
        message(FATAL_ERROR "ARM_NONE_EABI_CPU is ${ARM_NONE_EABI_CPU}.\n" "Please configure the target to cortex-m4.")
    endif()
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/cmsis-st-g4Config.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_CMSIS_OPTIONS})
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME cmsis-st-g4 CONFIG_PATH lib/cmake/cmsis-st-g4)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

# header-only build (no with-system/with-startup): no library artifact
# exists, drop the empty lib dirs left behind by the config fixup
if(NOT EXISTS "${CURRENT_PACKAGES_DIR}/lib/libcmsis-st-g4.a")
    file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/lib" "${CURRENT_PACKAGES_DIR}/lib")
endif()

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
