# freertos consumer package: provides unofficial::freertos::kernel (the kernel
# static library with the selected GCC Cortex-M port, one import location per
# configuration). The application owns FreeRTOSConfig.h — the kernel archive
# was built against the port's build-time config, so supply the same file via
# the FREERTOS_CUSTOM_CONFIG_FILE triplet variable or keep yours equivalent.
# A heap-N feature bakes heap_N.c into the archive; otherwise heap
# implementations ship as sources: compile one heap_N.c from
# ${FREERTOS_SRC_DIR}/memmang into the application.

include_guard(GLOBAL)
include(SelectLibraryConfigurations)

get_filename_component(FREERTOS_PREFIX "${CMAKE_CURRENT_LIST_DIR}/../.." ABSOLUTE)

find_path(freertos_INCLUDE_DIR FreeRTOS.h PATHS "${FREERTOS_PREFIX}/include/freertos" NO_DEFAULT_PATH)
find_library(freertos_LIBRARY_RELEASE NAMES freertos_kernel PATHS "${FREERTOS_PREFIX}/lib" NO_DEFAULT_PATH)
find_library(freertos_LIBRARY_DEBUG NAMES freertos_kernel PATHS "${FREERTOS_PREFIX}/debug/lib" NO_DEFAULT_PATH)
# not found library that debug build type, fallback to release
if(NOT freertos_LIBRARY_DEBUG)
    set(freertos_LIBRARY_DEBUG freertos_LIBRARY_RELEASE)
endif()
select_library_configurations(freertos)

if(NOT freertos_LIBRARY)
    set(freertos_FOUND FALSE)
    set(FREERTOS_FOUND FALSE)
    unset(FREERTOS_PREFIX)
    return()
endif()

mark_as_advanced(freertos_INCLUDE_DIR freertos_LIBRARY_RELEASE freertos_LIBRARY_DEBUG)

if(NOT TARGET unofficial::freertos::kernel)
    add_library(unofficial::freertos::kernel STATIC IMPORTED)
    set_target_properties(
        unofficial::freertos::kernel
        PROPERTIES
            IMPORTED_LOCATION "${freertos_LIBRARY_RELEASE}"
            IMPORTED_LOCATION_DEBUG "${freertos_LIBRARY_DEBUG}"
            MAP_IMPORTED_CONFIG_RELWITHDEBINFO Release
            MAP_IMPORTED_CONFIG_MINSIZEREL Release
    )
    target_include_directories(unofficial::freertos::kernel INTERFACE "${freertos_INCLUDE_DIR}")
endif()
set(FREERTOS_FOUND TRUE)
set(freertos_FOUND TRUE)

# heap_N.c sources for consumer-side compilation
set(FREERTOS_SRC_DIR "${FREERTOS_PREFIX}/src")

unset(FREERTOS_PREFIX)
