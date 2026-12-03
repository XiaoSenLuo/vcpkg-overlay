# cmsis-6 consumer package: provides CMSIS::Core, an imported target for the
# CMSIS-Core headers and the GIC IRQ controller static library.

set(CMSIS_6_VERSION "6.4.0")

cmake_path(SET CMSIS_6_PREFIX NORMALIZE "${CMAKE_CURRENT_LIST_DIR}/../..")

if(NOT TARGET CMSIS::Core)
    add_library(CMSIS::Core STATIC IMPORTED)
    set_target_properties(
        CMSIS::Core
        PROPERTIES
            IMPORTED_LOCATION
                "${CMSIS_6_PREFIX}/lib/${CMAKE_STATIC_LIBRARY_PREFIX}cmsis-core${CMAKE_STATIC_LIBRARY_SUFFIX}"
            INTERFACE_INCLUDE_DIRECTORIES "${CMSIS_6_PREFIX}/include"
    )
endif()

set(CMSIS_6_FOUND TRUE)
