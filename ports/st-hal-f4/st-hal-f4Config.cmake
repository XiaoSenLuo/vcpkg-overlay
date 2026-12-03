# st-hal-f4 consumer package: provides one HAL::STM32F4<SERIES> imported
# target per installed series library (e.g. HAL::STM32F407XX), plus the CMSIS
# device headers via its cmsis-st-f4 dependency.

include(CMakeFindDependencyMacro)
set(ST_HAL_F4_VERSION "1.8.6")

find_dependency(cmsis-st-f4 CONFIG)

cmake_path(SET STM32HAL_F4_PREFIX NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/../..")

file(GLOB _st_hal_libs "${STM32HAL_F4_PREFIX}/lib/libstm32f4-hal-*.a")
foreach(_lib IN LISTS _st_hal_libs)
    get_filename_component(_name "${_lib}" NAME)
    string(REGEX REPLACE "^libstm32f4-hal-" "" _series "${_name}")
    string(REGEX REPLACE "\\.a$" "" _series "${_series}")
    string(TOUPPER "${_series}" _tgt)
    if(NOT TARGET HAL::${_tgt})
        add_library(HAL::${_tgt} STATIC IMPORTED)
        set_target_properties(
            HAL::${_tgt}
            PROPERTIES
                IMPORTED_LOCATION "${_lib}"
                INTERFACE_INCLUDE_DIRECTORIES "${STM32HAL_F4_PREFIX}/include"
                INTERFACE_LINK_LIBRARIES "CMSIS::STM32F4"
        )
    endif()
endforeach()
unset(_lib)
unset(_series)
unset(_tgt)

set(ST_HAL_F4_FOUND TRUE)
