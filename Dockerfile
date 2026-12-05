# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
# One ArtCraft app for Unraid on LinuxServer.io's baseimage-selkies, streamed to
# the browser. Every app builds from this file; APP picks which one, and
# apps.json holds the list. The build installs each app's newest release, and
# the container fetches later ones by itself (craft-update).
#
# The apps are winit and wgpu programs that speak Wayland natively, so Selkies
# runs its window manager in Wayland mode. They render on the GPU when one is
# passed in and fall back to Mesa's software drivers otherwise.

# renovate: datasource=docker depName=ghcr.io/linuxserver/baseimage-selkies
ARG BASE_TAG=ubunturesolute@sha256:0875db2b19baa803ea53826a3d30ea34787b410ba21e8734a0de4467b697aa1f
FROM ghcr.io/linuxserver/baseimage-selkies:${BASE_TAG}

ARG APP
ARG APP_TITLE
ARG APP_VERSION
ARG TARGETARCH

LABEL maintainer="junkerderprovinz"
LABEL org.opencontainers.image.title="${APP}"
LABEL org.opencontainers.image.description="${APP_TITLE} for Unraid with a Selkies web desktop, in your browser without a VNC client"
LABEL org.opencontainers.image.source="https://github.com/junkerderprovinz/artcraft-apps"
LABEL org.opencontainers.image.version="${APP_VERSION}"
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
LABEL org.opencontainers.image.vendor="junkerderprovinz"

# TITLE feeds the PWA manifest; SELKIES_UI_TITLE is the visible tab/sidebar
# title of the Selkies web client. Selkies will not start with basic auth on and
# no password, so SELKIES_ENABLE_BASIC_AUTH=false keeps the no-login default;
# Selkies still asks for HTTP basic auth once a real CUSTOM_USER/PASSWORD is
# set.
#
# RESTART_APP=true has the Selkies window manager run the autostart again once
# the app has exited; otherwise closing the app leaves an empty screen until the
# container restarts. Each image runs a single app, so SELKIES_SESSION_SWITCH
# takes the switch to the Selkies desktop shell out of the window menus.
#
# The apps draw their own title bar, so NO_DECOR drops the one the window
# manager would add on top of it. SELKIES_APP_LOGS keeps the app's error output
# in the container log, where the base would discard it.
ENV TITLE="${APP_TITLE}" \
    SELKIES_UI_TITLE="${APP_TITLE}" \
    SELKIES_ENABLE_BASIC_AUTH="false" \
    PIXELFLUX_WAYLAND="true" \
    NO_DECOR="true" \
    RESTART_APP="true" \
    SELKIES_SESSION_SWITCH="false" \
    SELKIES_APP_LOGS="true" \
    CRAFT_APP="${APP}" \
    CRAFT_TITLE="${APP_TITLE}" \
    CRAFT_VERSION="${APP_VERSION}" \
    CRAFT_HOME="/config/.local/share/craft-updates"

# The release's SHA256SUMS.txt is checked before the package is installed. The
# packages declare their libraries; on top of that come Mesa's Vulkan and EGL
# drivers for the software fallback, the GTK desktop portal for the file
# dialogs, the ALSA to PulseAudio bridge so sound reaches the browser, and the
# metric-compatible office fonts, since Word, Excel and PowerPoint files ask
# for Calibri, Cambria and Arial by name.
#
# GitHub's release downloads sometimes answer 618, which curl retries only
# with --retry-all-errors.
#
# The upgrade takes the fixes Ubuntu and Docker have published since
# LinuxServer built the base. Its edits to package config files such as
# sudoers are kept.
WORKDIR /tmp
RUN set -eux; \
    case "${TARGETARCH}" in \
        amd64) arch=x86_64 ;; \
        arm64) arch=aarch64 ;; \
        *) echo "unsupported architecture ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    deb="${APP}-${APP_VERSION}-linux-${arch}.deb"; \
    url="https://github.com/storytold/${APP}/releases/download/v${APP_VERSION}"; \
    curl -fsSL --retry 3 --retry-all-errors --retry-delay 10 -o "${deb}" "${url}/${deb}"; \
    curl -fsSL --retry 3 --retry-all-errors --retry-delay 10 -o SHA256SUMS.txt "${url}/SHA256SUMS.txt"; \
    grep " ${deb}\$" SHA256SUMS.txt > deb.sha256; \
    sha256sum -c deb.sha256; \
    apt-get update; \
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y \
        -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        "/tmp/${deb}" \
        mesa-vulkan-drivers libegl-mesa0 libgl1-mesa-dri \
        xdg-desktop-portal xdg-desktop-portal-gtk \
        libasound2-plugins \
        fontconfig \
        fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji \
        fonts-dejavu-core fonts-liberation fonts-crosextra-carlito fonts-crosextra-caladea; \
    test -x "/usr/bin/${APP}"; \
    fc-cache -f >/dev/null 2>&1 || true; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/*
WORKDIR /

COPY rootfs/ /

# CR is stripped so a Windows checkout cannot break the banner. The base's own
# adduser branding is blanked so the log shows only the print-banner.sh block.
COPY .github/assets/banner-raw.txt /usr/local/share/banner-raw.txt
RUN tr -d '\r' < /usr/local/share/banner-raw.txt > /usr/local/share/banner.txt; \
    rm -f /usr/local/share/banner-raw.txt; \
    : > /etc/s6-overlay/s6-rc.d/init-adduser/branding 2>/dev/null || true

# Tab and sidebar icon of the Selkies web client.
COPY .github/assets/icons/${APP}.png /usr/share/selkies/www/icon.png

RUN chmod +x /usr/local/bin/print-banner.sh \
             /etc/s6-overlay/s6-rc.d/init-craft/run \
             /etc/s6-overlay/s6-rc.d/svc-craft-ready/run \
             /etc/s6-overlay/s6-rc.d/init-craft-update/run \
             /etc/s6-overlay/s6-rc.d/svc-craft-update/run \
             /usr/local/bin/craft-update \
             /defaults/autostart

EXPOSE 3001
VOLUME /config
