PKG_CODE="SSTlvor"
VERSION="1.3.7"
URL="https://downloads.xiph.org/releases/vorbis/libvorbis-${VERSION}.tar.gz"
SHA256="0e982409a9c3fc82ee06e08205b1355e5c6aa4c36bca58146ef399621b0ce5ab"

build_libvorbis() {
    banner "Building: libvorbis ${VERSION}"
    local dest="${STAGING}/libvorbis"
    local source_dir="${WORK}/libvorbis-${VERSION}"
    rm -rf "$dest" "$source_dir"
    ensure_deps libvorbis
    download "${URL}" "${SOURCES}/libvorbis-${VERSION}.tar.gz"
    verify_sha256 "${SOURCES}/libvorbis-${VERSION}.tar.gz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/libvorbis-${VERSION}.tar.gz"
    std_cross_build libvorbis "$source_dir" "$dest" --enable-shared --disable-static --with-ogg="${SYSROOT}${PREFIX}" --disable-examples
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig" "${SYSROOT}${PREFIX}/include"
    cp -rP "$dest${PREFIX}/lib"/libvorbis*.so* "${SYSROOT}${PREFIX}/lib/"
    cp -r "$dest${PREFIX}/include/vorbis" "${SYSROOT}${PREFIX}/include/"
    cp "$dest${PREFIX}/lib/pkgconfig"/*.pc "${SYSROOT}${PREFIX}/lib/pkgconfig/"
    pkg_staging "$PKG_CODE" "$VERSION" "$dest" "${PACKAGES_DIR}/libvorbis"
}
