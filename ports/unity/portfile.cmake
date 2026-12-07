vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO ThrowTheSwitch/Unity
    REF "v${VERSION}"
    SHA512
        261ca0e7ca882cb702af287e2478d64d365eba77b8fe1d45691274e55df7f2d28de2b0d75fd6e828eef8ead14b184392aace2b9615a07a652c1573dfc499eb99
    HEAD_REF master
)

vcpkg_check_features(
    OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES fixture UNITY_EXTENSION_FIXTURE memory UNITY_EXTENSION_MEMORY
)

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}" OPTIONS ${FEATURE_OPTIONS})

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME unity CONFIG_PATH lib/cmake/unity)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
