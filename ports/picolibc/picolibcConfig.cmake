# picolibc consumer package: provides unofficial::picolibc, an interface target
# carrying the compiler and linker flags that replace the C library bundled
# with the arm-none-eabi toolchain (newlib).

set(PICOLIBC_VERSION "1.8.12")

get_filename_component(PICOLIBC_PREFIX "${CMAKE_CURRENT_LIST_DIR}/../.." ABSOLUTE)

find_program(PICOLIBC_GCC_EXECUTABLE NAMES arm-none-eabi-gcc)
if(NOT PICOLIBC_GCC_EXECUTABLE)
    message(FATAL_ERROR "picolibc: arm-none-eabi-gcc was not found on PATH")
endif()
execute_process(
    COMMAND
    "${PICOLIBC_GCC_EXECUTABLE}"
    -print-file-name=include
    OUTPUT_VARIABLE
    _picolibc_gcc_include
    OUTPUT_STRIP_TRAILING_WHITESPACE
    RESULT_VARIABLE
    _picolibc_gcc_include_result
)
if(NOT _picolibc_gcc_include_result EQUAL 0 OR "${_picolibc_gcc_include}" STREQUAL "include")
    message(FATAL_ERROR "picolibc: could not query the arm-none-eabi-gcc include directory")
endif()

if(NOT TARGET unofficial::picolibc)
    add_library(unofficial::picolibc INTERFACE IMPORTED)
    # -nostdinc drops every default include directory, the toolchain's newlib
    # headers among them. The specs file adds picolibc's own headers back; the
    # GCC headers that -nostdinc removed along with newlib are re-added by hand.
    target_compile_options(
        unofficial::picolibc
        INTERFACE
            "-nostdinc"
            "-isystem"
            "${_picolibc_gcc_include}"
            "--specs=${PICOLIBC_PREFIX}/lib/picolibc.specs"
            "--picolibc-prefix=${PICOLIBC_PREFIX}"
            "--sysroot=${PICOLIBC_PREFIX}"
    )
    target_link_options(
        unofficial::picolibc
        INTERFACE
            "--specs=${PICOLIBC_PREFIX}/lib/picolibc.specs"
            "--picolibc-prefix=${PICOLIBC_PREFIX}"
            "--sysroot=${PICOLIBC_PREFIX}"
            "-nostdlib"
            "-nostartfiles"
    )
    target_include_directories(unofficial::picolibc INTERFACE "${PICOLIBC_PREFIX}/include")
    # libc and the libm stub come from picolibc and are found through the
    # specs search paths; libgcc comes from the toolchain. No startup code and
    # no OS interface are linked: real SDKs provide both (their own CRT and a
    # minimal POSIX/OS API on top of it). Applications without an SDK can link
    # picolibc's own crt0 and semihost libraries themselves (see usage).
    target_link_libraries(unofficial::picolibc INTERFACE "-lc" "-lm" "-lgcc")
endif()

unset(_picolibc_gcc_include)
unset(_picolibc_gcc_include_result)

set(PICOLIBC_FOUND TRUE)
