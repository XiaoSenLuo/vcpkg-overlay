
set(VCPKG_POLICY_EMPTY_PACKAGE enabled)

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

set(BASE_URL "https://github.com/oneclick/rubyinstaller2/releases/download/")
set(RELEASE "RubyInstaller-${VERSION}-1/")
set(ARCHIVE "rubyinstaller-${VERSION}-1-x64")

set(URL "${BASE_URL}${RELEASE}${ARCHIVE}.7z")

vcpkg_download_distfile(
    ARCHIVE_PATH
    URLS
        "${URL}"
    SHA512
        7eecab31bd7f39c9580baaa0c757999bc7d5e2d2f285ac9434debc8e9a76e1b0495e9255cc3957151623db4a9e937fc3409bdcd30072707a767dfc53ec3a2703
    FILENAME ${ARCHIVE}.7z
)

file(MAKE_DIRECTORY "${CURRENT_PACKAGES_DIR}/tools")
message(STATUS "ARCHIVE_PATH: '${ARCHIVE_PATH}'")
vcpkg_execute_in_download_mode(
    COMMAND
    "${CMAKE_COMMAND}"
    -E
    tar
    xf
    "${ARCHIVE_PATH}"
    WORKING_DIRECTORY
    "${CURRENT_PACKAGES_DIR}/tools"
)

file(RENAME "${CURRENT_PACKAGES_DIR}/tools/${ARCHIVE}" "${CURRENT_PACKAGES_DIR}/tools/${PORT}")

vcpkg_install_copyright(FILE_LIST "${CURRENT_PACKAGES_DIR}/tools/${PORT}/LICENSE.txt")
