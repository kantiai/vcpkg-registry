vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kantiai/kanti-tts-c
    REF "v${VERSION}"
    SHA512 1109c771b369c4321bdc16d211e6a4b646573130dccf3e7aa39e4ac2c3dc5603034e80080dd36cb4c422d08ef055a427ff1788cb996345a82b4d8c2cdd75c36f
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DKANTI_BUILD_TESTS=OFF
        -DKANTI_BUILD_EXAMPLES=OFF
)
vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME Kanti CONFIG_PATH lib/cmake/Kanti)
vcpkg_fixup_pkgconfig()
vcpkg_copy_pdbs()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/share/doc" "${CURRENT_PACKAGES_DIR}/debug/share")
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE" "${SOURCE_PATH}/NOTICE" "${SOURCE_PATH}/CMUDICT-LICENSE")
