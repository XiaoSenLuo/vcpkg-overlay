# cmsis_device_f4 has no build system of its own; this port installs the
# CMSIS device headers and the system/startup template sources with its own
# CMakeLists.txt. The series feature selected in the manifest (stm32f407xx
# etc.) becomes an INTERFACE compile definition (-DSTM32F407xx) on the
# unofficial::st::cmsis::f4 target, which is picked up by the HAL library build
# (st-hal-f4) and by applications. The optional with-system / with-startup
# features compile the selected series' templates into one static library
# (libcmsis-st-f4.a), which unofficial::st::cmsis::f4 then exports in place of the
# header-only interface.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO STMicroelectronics/cmsis_device_f4
    REF 8c79dcf2f1d866d139a5d66240083ae6194b6dd1 # v2.6.12
    SHA512
        79b53061a7f05c52522dcbed9a848896f3cf0ec2283cd6e5475de748b4a9143d74531dd5d3fea7200220d39a103cacd6899b129d65120deadfafc856e0851fcd
    HEAD_REF main
)

# FEATURES holds the port's active features (VCPKG_MANIFEST_FEATURES is a
# consumer-side toolchain variable and is empty in portfiles). Each series
# feature maps to its exact ST device macro — ST keeps the package placeholder
# 'x' lowercase (STM32F407xx, STM32F401xC, ...), so the macro names are
# spelled out instead of being derived from the feature name.
vcpkg_check_features(
    OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        stm32f401xc
        Z_STM32F401xC
        stm32f401xe
        Z_STM32F401xE
        stm32f405xx
        Z_STM32F405xx
        stm32f407xx
        Z_STM32F407xx
        stm32f410cx
        Z_STM32F410Cx
        stm32f410rx
        Z_STM32F410Rx
        stm32f410tx
        Z_STM32F410Tx
        stm32f411xe
        Z_STM32F411xE
        stm32f412cx
        Z_STM32F412Cx
        stm32f412rx
        Z_STM32F412Rx
        stm32f412vx
        Z_STM32F412Vx
        stm32f412zx
        Z_STM32F412Zx
        stm32f413xx
        Z_STM32F413xx
        stm32f415xx
        Z_STM32F415xx
        stm32f417xx
        Z_STM32F417xx
        stm32f423xx
        Z_STM32F423xx
        stm32f427xx
        Z_STM32F427xx
        stm32f429xx
        Z_STM32F429xx
        stm32f437xx
        Z_STM32F437xx
        stm32f439xx
        Z_STM32F439xx
        stm32f446xx
        Z_STM32F446xx
        stm32f469xx
        Z_STM32F469xx
        stm32f479xx
        Z_STM32F479xx
        with-startup
        Z_WITH_STARTUP
        with-system
        Z_WITH_SYSTEM
)

# -D<MACRO> flags for the exported unofficial::st::cmsis::f4 target; CMSIS_ST_F4_SERIES
# (lowercase entries, = the feature names) drives st-hal-f4's per-series build
set(Z_ST_F4_MACROS
    STM32F401xC
    STM32F401xE
    STM32F405xx
    STM32F407xx
    STM32F410Cx
    STM32F410Rx
    STM32F410Tx
    STM32F411xE
    STM32F412Cx
    STM32F412Rx
    STM32F412Vx
    STM32F412Zx
    STM32F413xx
    STM32F415xx
    STM32F417xx
    STM32F423xx
    STM32F427xx
    STM32F429xx
    STM32F437xx
    STM32F439xx
    STM32F446xx
    STM32F469xx
    STM32F479xx
)
set(SERIES_DEFINES "")
set(SERIES_LIST "")
foreach(_macro IN LISTS Z_ST_F4_MACROS)
    if(Z_${_macro})
        string(APPEND SERIES_DEFINES " -D${_macro}")
        string(TOLOWER "${_macro}" _f)
        list(APPEND SERIES_LIST "${_f}")
    endif()
endforeach()
unset(Z_ST_F4_MACROS)
unset(_macro)
unset(_f)

# options for the with-system/with-startup library build: feature switches,
# the series macro(s), and the consumer's core selection (ARM_NONE_EABI_*
# arrive via the triplet's VCPKG_ENV_PASSTHROUGH environment; port builds
# never see consumer cache variables)
set(ST_CMSIS_OPTIONS ${FEATURE_OPTIONS})
if(SERIES_DEFINES)
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_SERIES_DEFINES=${SERIES_DEFINES}")
endif()
if(SERIES_LIST)
    # lists cannot travel through OPTIONS (semicolons would split the
    # argument); pass a space-joined string and separate_arguments() it in
    # the project
    string(JOIN " " SERIES_LIST_STR ${SERIES_LIST})
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_F4_SERIES_LOWER=${SERIES_LIST_STR}")
    unset(SERIES_LIST_STR)
endif()
if(DEFINED ENV{ARM_NONE_EABI_CPU} AND NOT "$ENV{ARM_NONE_EABI_CPU}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_CPU=$ENV{ARM_NONE_EABI_CPU}")
endif()
if(DEFINED ENV{ARM_NONE_EABI_FPU} AND NOT "$ENV{ARM_NONE_EABI_FPU}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FPU=$ENV{ARM_NONE_EABI_FPU}")
endif()
if(DEFINED ENV{ARM_NONE_EABI_FLOAT_ABI} AND NOT "$ENV{ARM_NONE_EABI_FLOAT_ABI}" STREQUAL "")
    list(APPEND ST_CMSIS_OPTIONS "-DCMSIS_ST_FLOAT_ABI=$ENV{ARM_NONE_EABI_FLOAT_ABI}")
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${ST_CMSIS_OPTIONS})
vcpkg_cmake_install()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")

configure_file(
    "${CMAKE_CURRENT_LIST_DIR}/cmsis-st-f4Config.cmake.in"
    "${CURRENT_PACKAGES_DIR}/share/${PORT}/cmsis-st-f4Config.cmake"
    @ONLY
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.md")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
