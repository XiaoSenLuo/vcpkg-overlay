# cmsis-6 consumer package: provides unofficial::cmsis-6::core, an imported target for the
# CMSIS-Core headers and the GIC IRQ controller static library.

set(CMSIS_6_VERSION "6.4.0")

cmake_path(SET CMSIS_6_PREFIX NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/../..")

if(NOT TARGET unofficial::cmsis-6::core)
    add_library(unofficial::cmsis-6::core STATIC IMPORTED)
    set_target_properties(
        unofficial::cmsis-6::core
        PROPERTIES
            IMPORTED_LOCATION
                "${CMSIS_6_PREFIX}/lib/${CMAKE_STATIC_LIBRARY_PREFIX}cmsis-core${CMAKE_STATIC_LIBRARY_SUFFIX}"
            IMPORTED_LOCATION_DEBUG
                "${CMSIS_6_PREFIX}/debug/lib/${CMAKE_STATIC_LIBRARY_PREFIX}cmsis-core${CMAKE_STATIC_LIBRARY_SUFFIX}"
            INTERFACE_INCLUDE_DIRECTORIES "${CMSIS_6_PREFIX}/include"
    )
endif()

set(CMSIS_6_FOUND TRUE)
