# st-hal-f4 consumer package: provides unofficial::st::hal::f4, an imported
# target for the single installed HAL series library (the series is selected
# via a cmsis-st-f4 feature), plus the CMSIS device headers through the
# unofficial::st::cmsis::f4 dependency.

include(CMakeFindDependencyMacro)
set(ST_HAL_F4_VERSION "1.8.6")

find_dependency(cmsis-st-f4 CONFIG)

cmake_path(SET STM32HAL_F4_PREFIX NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/../..")

file(GLOB _st_hal_libs "${STM32HAL_F4_PREFIX}/lib/libstm32f4-hal-*.a")
list(LENGTH _st_hal_libs _st_hal_lib_count)
if(_st_hal_lib_count GREATER 1)
    message(
        FATAL_ERROR
        "st-hal-f4 exports a single HAL library (${_st_hal_lib_count} series libraries installed); select exactly one series feature on cmsis-st-f4"
    )
endif()

if(_st_hal_libs AND NOT TARGET unofficial::st::hal::f4)
    # map the release library path to its debug twin for Debug consumers
    string(REPLACE "/lib/" "/debug/lib/" _st_hal_lib_debug "${_st_hal_libs}")
    add_library(unofficial::st::hal::f4 STATIC IMPORTED)
    set_target_properties(
        unofficial::st::hal::f4
        PROPERTIES
            IMPORTED_LOCATION "${_st_hal_libs}"
            IMPORTED_LOCATION_DEBUG "${_st_hal_lib_debug}"
            INTERFACE_INCLUDE_DIRECTORIES "${STM32HAL_F4_PREFIX}/include"
            INTERFACE_LINK_LIBRARIES "unofficial::st::cmsis::f4"
    )
    target_compile_definitions(unofficial::st::hal::f4 INTERFACE USE_FULL_LL_DRIVER USE_HAL_DRIVER)
endif()
unset(_st_hal_libs)
unset(_st_hal_lib_count)

set(ST_HAL_F4_FOUND TRUE)
