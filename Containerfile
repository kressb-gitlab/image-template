FROM ghcr.io/ublue-os/bazzite:unstable as bazzite

RUN --mount=type=bind,source=build_files,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    /ctx/build.sh
