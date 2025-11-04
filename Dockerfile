FROM archlinux:multilib-devel
RUN useradd -c "Build User" -d /home/builduser -m -s /bin/bash -U builduser
RUN echo "builduser ALL = (ALL) NOPASSWD: ALL" > /etc/sudoers.d/builduser
RUN pacman -Syu --needed --noconfirm cmake git ninja
#
RUN mkdir mingw-w64-environment && chown builduser:builduser mingw-w64-environment && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-environment.git
RUN cd mingw-w64-environment && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-pkg-config && chown builduser:builduser mingw-w64-pkg-config && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-pkg-config.git
RUN cd mingw-w64-pkg-config && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-wine && chown builduser:builduser mingw-w64-wine && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-wine.git
RUN cd mingw-w64-wine && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-zlib && chown builduser:builduser mingw-w64-zlib && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-zlib.git
RUN cd mingw-w64-zlib && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-cmake && chown builduser:builduser mingw-w64-cmake && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-cmake.git
RUN cd mingw-w64-cmake && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-configure && chown builduser:builduser mingw-w64-configure && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-configure.git
RUN cd mingw-w64-configure && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-meson && chown builduser:builduser mingw-w64-meson && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-meson.git
RUN cd mingw-w64-meson && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-openssl && chown builduser:builduser mingw-w64-openssl && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-openssl.git
RUN cd mingw-w64-openssl && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-pdcurses && chown builduser:builduser mingw-w64-pdcurses && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-pdcurses.git
RUN cd mingw-w64-pdcurses && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-brotli && chown builduser:builduser mingw-w64-brotli && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-brotli.git
RUN cd mingw-w64-brotli && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-bzip2 && chown builduser:builduser mingw-w64-bzip2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-bzip2.git
RUN cd mingw-w64-bzip2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-cppwinrt && chown builduser:builduser mingw-w64-cppwinrt && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-cppwinrt.git
RUN cd mingw-w64-cppwinrt && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-expat && chown builduser:builduser mingw-w64-expat && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-expat.git
RUN cd mingw-w64-expat && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-graphite && chown builduser:builduser mingw-w64-graphite && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-graphite.git
RUN cd mingw-w64-graphite && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-icu && chown builduser:builduser mingw-w64-icu && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-icu.git
RUN cd mingw-w64-icu && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libffi && chown builduser:builduser mingw-w64-libffi && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libffi.git
RUN cd mingw-w64-libffi && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libiconv && chown builduser:builduser mingw-w64-libiconv && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libiconv.git
RUN cd mingw-w64-libiconv && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libjpeg-turbo && chown builduser:builduser mingw-w64-libjpeg-turbo && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libjpeg-turbo.git
RUN cd mingw-w64-libjpeg-turbo && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libnghttp2 && chown builduser:builduser mingw-w64-libnghttp2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libnghttp2.git
RUN cd mingw-w64-libnghttp2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libpng && chown builduser:builduser mingw-w64-libpng && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libpng.git
RUN cd mingw-w64-libpng && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libssh2 && chown builduser:builduser mingw-w64-libssh2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libssh2.git
RUN cd mingw-w64-libssh2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-lzo && chown builduser:builduser mingw-w64-lzo && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-lzo.git
RUN cd mingw-w64-lzo && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-termcap && chown builduser:builduser mingw-w64-termcap && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-termcap.git
RUN cd mingw-w64-termcap && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-vulkan-headers && chown builduser:builduser mingw-w64-vulkan-headers && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-vulkan-headers.git
RUN cd mingw-w64-vulkan-headers && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-xz && chown builduser:builduser mingw-w64-xz && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-xz.git
RUN cd mingw-w64-xz && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-zstd && chown builduser:builduser mingw-w64-zstd && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-zstd.git
RUN cd mingw-w64-zstd && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-dbus && chown builduser:builduser mingw-w64-dbus && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-dbus.git
RUN cd mingw-w64-dbus && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-freetype2-bootstrap && chown builduser:builduser mingw-w64-freetype2-bootstrap && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-freetype2-bootstrap.git
RUN cd mingw-w64-freetype2-bootstrap && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libunistring && chown builduser:builduser mingw-w64-libunistring && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libunistring.git
RUN cd mingw-w64-libunistring && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libxml2 && chown builduser:builduser mingw-w64-libxml2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libxml2.git
RUN cd mingw-w64-libxml2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-pixman && chown builduser:builduser mingw-w64-pixman && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-pixman.git
RUN cd mingw-w64-pixman && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-readline && chown builduser:builduser mingw-w64-readline && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-readline.git
RUN cd mingw-w64-readline && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-vulkan-icd-loader && chown builduser:builduser mingw-w64-vulkan-icd-loader && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-vulkan-icd-loader.git
RUN cd mingw-w64-vulkan-icd-loader && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-fontconfig && chown builduser:builduser mingw-w64-fontconfig && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-fontconfig.git
RUN cd mingw-w64-fontconfig && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-gettext && chown builduser:builduser mingw-w64-gettext && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-gettext.git
RUN cd mingw-w64-gettext && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libidn2 && chown builduser:builduser mingw-w64-libidn2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libidn2.git
RUN cd mingw-w64-libidn2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-pcre2 && chown builduser:builduser mingw-w64-pcre2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-pcre2.git
RUN cd mingw-w64-pcre2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-sqlite && chown builduser:builduser mingw-w64-sqlite && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-sqlite.git
RUN cd mingw-w64-sqlite && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-glib2 && chown builduser:builduser mingw-w64-glib2 && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-glib2.git
RUN cd mingw-w64-glib2 && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-libpsl && chown builduser:builduser mingw-w64-libpsl && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-libpsl.git
RUN cd mingw-w64-libpsl && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-postgresql && chown builduser:builduser mingw-w64-postgresql && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-postgresql.git
RUN cd mingw-w64-postgresql && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-cairo-bootstrap && chown builduser:builduser mingw-w64-cairo-bootstrap && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-cairo-bootstrap.git
RUN cd mingw-w64-cairo-bootstrap && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-curl && chown builduser:builduser mingw-w64-curl && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-curl.git
RUN cd mingw-w64-curl && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-harfbuzz && chown builduser:builduser mingw-w64-harfbuzz && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-harfbuzz.git
RUN cd mingw-w64-harfbuzz && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-mariadb-connector-c && chown builduser:builduser mingw-w64-mariadb-connector-c && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-mariadb-connector-c.git
RUN cd mingw-w64-mariadb-connector-c && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN mkdir mingw-w64-qt6-base && chown builduser:builduser mingw-w64-qt6-base && sudo -u builduser git clone https://aur.archlinux.org/mingw-w64-qt6-base.git
RUN cd mingw-w64-qt6-base && sudo -u builduser makepkg --syncdeps --install --asdeps --noconfirm --skippgpcheck
#
RUN sudo -u builduser git clone https://gitlab.com/openconnect/openconnect-gui.git
RUN cd openconnect-gui && sudo -u builduser x86_64-w64-mingw32-cmake . -DCMAKE_BUILD_TYPE=Debug
RUN cd openconnect-gui && sudo -u builduser cmake --build . --config Debug
