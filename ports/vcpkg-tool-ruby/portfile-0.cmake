# Shared host-tool port providing a pinned Ruby interpreter for ports that
# need to run Ruby tooling at build time (cmock's mock generator, ceedling).
# vcpkg's own acquisition (vcpkg_find_acquire_program(RUBY)) still provides
# RubyInstaller 2.7.4 x86 and the official registry has no ruby port, and the
# individual ports pinning their own interpreter copies proved hard to
# maintain, so the pin lives here once and consumers depend on this port.

if(VCPKG_CROSSCOMPILING)
    message(FATAL_ERROR "vcpkg-tool-ruby is a host only port")
endif()
if(NOT CMAKE_HOST_WIN32)
    message(FATAL_ERROR "vcpkg-tool-ruby is only available for Windows hosts so far")
endif()
# CMAKE_HOST_SYSTEM_PROCESSOR is empty in vcpkg's script-mode portfiles, so
# the host architecture comes from the environment (AMD64 = x64)
if(NOT "$ENV{PROCESSOR_ARCHITECTURE}" STREQUAL "AMD64")
    message(FATAL_ERROR "vcpkg-tool-ruby is only available for x64 hosts so far")
endif()

vcpkg_download_distfile(
    RUBY_ARCHIVE
    URLS
        "https://github.com/oneclick/rubyinstaller2/releases/download/RubyInstaller-3.4.9-1/rubyinstaller-3.4.9-1-x64.7z"
    SHA512
        2b6625ffd7fdcee017ad4666294b522d329341c61bd0484b4379fb06bc0a1c465c075fcd178d46661a5af65fdebe360fa97ac6520e28137967282cdc0cc0eb34
    FILENAME rubyinstaller-3.4.9-1-x64.7z
)

set(RUBY_EXTRACT_DIR "${CURRENT_BUILDTREES_DIR}/ruby")
file(REMOVE_RECURSE "${RUBY_EXTRACT_DIR}")
file(MAKE_DIRECTORY "${RUBY_EXTRACT_DIR}")
vcpkg_execute_in_download_mode(
    COMMAND
    "${CMAKE_COMMAND}"
    -E
    tar
    xf
    "${RUBY_ARCHIVE}"
    WORKING_DIRECTORY
    "${RUBY_EXTRACT_DIR}"
)

# the archive unpacks into a single top-level directory; flatten it so that
# tools/ruby is the interpreter root
file(GLOB RUBY_ENTRIES LIST_DIRECTORIES true "${RUBY_EXTRACT_DIR}/*")
list(LENGTH RUBY_ENTRIES RUBY_ENTRY_COUNT)
if(RUBY_ENTRY_COUNT EQUAL 1 AND IS_DIRECTORY "${RUBY_ENTRIES}")
    set(RUBY_ROOT "${RUBY_ENTRIES}")
else()
    set(RUBY_ROOT "${RUBY_EXTRACT_DIR}")
endif()

set(RUBY_EXECUTABLE "")
foreach(CAND "${RUBY_ROOT}/bin/ruby.exe" "${RUBY_ROOT}/ruby.exe")
    if(EXISTS "${CAND}")
        set(RUBY_EXECUTABLE "${CAND}")
        break()
    endif()
endforeach()
if(RUBY_EXECUTABLE STREQUAL "")
    message(FATAL_ERROR "ruby.exe not found in the extracted RubyInstaller archive")
endif()

vcpkg_execute_required_process(
    COMMAND "${RUBY_EXECUTABLE}" --version
    WORKING_DIRECTORY "${CURRENT_BUILDTREES_DIR}"
    LOGNAME "ruby-version"
    OUTPUT_VARIABLE RUBY_VERSION_OUTPUT
    OUTPUT_STRIP_TRAILING_WHITESPACE
)
if(NOT RUBY_VERSION_OUTPUT MATCHES "^ruby ([0-9]+)\.")
    message(FATAL_ERROR "ruby failed to run: '${RUBY_VERSION_OUTPUT}'")
endif()
if(CMAKE_MATCH_1 LESS 3)
    message(FATAL_ERROR "ruby is too old (needs >= 3.0): '${RUBY_VERSION_OUTPUT}'")
endif()

# stable directory name: the canonical vcpkg contract for port-installed
# tools (glib's tools/glib, protobuf's tools/protobuf, ...). Consumers
# reference ${CURRENT_HOST_INSTALLED_DIR}/tools/ruby by fixed path; the
# dependency resolution guarantees a single vcpkg-tool-ruby version per
# installed tree, so versioned directory names are neither needed nor
# usable with that pattern
file(COPY "${RUBY_ROOT}/" DESTINATION "${CURRENT_PACKAGES_DIR}/tools/ruby")

vcpkg_install_copyright(FILE_LIST "${RUBY_ROOT}/LICENSE.txt")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
