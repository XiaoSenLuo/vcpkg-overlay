# bootgen ships only a Linux Makefile, so this file drives the same sources with
# CMake. Source set, include directories and the archive for lms-hash-sigs
# follow upstream's Makefile.

cmake_minimum_required(VERSION 3.20)
project(bootgen VERSION 2025.2.0 LANGUAGES C CXX)

set(CMAKE_C_STANDARD 11)
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(OpenSSL REQUIRED)
find_package(Threads REQUIRED)

set(BOOTGEN_INCLUDE_DIRS
    bisonflex
    common/include
    lms-hash-sigs
    spartanup/include
    utils/include
    versal/include
    versal_2ve_2vm/include
    win_include
    zynq/include
    zynqmp/include
)

file(
    GLOB BOOTGEN_SOURCES
    CONFIGURE_DEPENDS
    bisonflex/*.cpp
    common/src/*.cpp
    spartanup/src/*.cpp
    utils/src/*.c
    utils/src/*.cpp
    versal/src/*.cpp
    versal_2ve_2vm/src/*.cpp
    zynq/src/*.cpp
    zynqmp/src/*.cpp
)

file(GLOB HSS_SOURCES CONFIGURE_DEPENDS lms-hash-sigs/*.c)
list(FILTER HSS_SOURCES EXCLUDE REGEX "/hss_thread_")

# MSVC has no pthreads; hss_thread_single.c executes the work items inline.
if(CMAKE_USE_PTHREADS_INIT)
    list(APPEND HSS_SOURCES lms-hash-sigs/hss_thread_pthread.c)
else()
    list(APPEND HSS_SOURCES lms-hash-sigs/hss_thread_single.c)
endif()

# lms-hash-sigs/fips202.c is a byte-identical copy of utils/src/fips202.c. The
# archive lets the linker keep only the copy that is already linked, as with
# upstream's hss_lib_thread.a.
add_library(hss_lib_thread STATIC ${HSS_SOURCES})
target_compile_definitions(hss_lib_thread PRIVATE OPENSSL_SUPPRESS_DEPRECATED)
# sha256.h of lms-hash-sigs uses OpenSSL's SHA-256 implementation
target_link_libraries(hss_lib_thread PUBLIC OpenSSL::SSL Threads::Threads)

add_executable(bootgen ${BOOTGEN_SOURCES})
target_include_directories(bootgen PRIVATE ${BOOTGEN_INCLUDE_DIRS})
target_compile_definitions(
    bootgen
    PRIVATE "RDI_VERSION=\"${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}\"" OPENSSL_SUPPRESS_DEPRECATED
)
if(MSVC)
    # The checked-in flex scanners include <unistd.h> unless flex's own switch is set
    target_compile_definitions(bootgen PRIVATE YY_NO_UNISTD_H)
endif()
target_link_libraries(bootgen PRIVATE hss_lib_thread)

install(TARGETS bootgen RUNTIME DESTINATION tools/bootgen)
