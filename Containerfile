# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /

# ──────────────────────────────────────────────
# Base Image: Aurora (developer-focused, KDE) — Nvidia variant
# ──────────────────────────────────────────────
FROM ghcr.io/ublue-os/aurora-nvidia-open:stable

# ──────────────────────────────────────────────
# COSMIC Desktop (via ryanabx COPR)
# ──────────────────────────────────────────────
RUN wget https://copr.fedorainfracloud.org/coprs/ryanabx/cosmic-epoch/repo/fedora-$(rpm -E %fedora)/ryanabx-cosmic-epoch-fedora-$(rpm -E %fedora).repo \
        -O /etc/yum.repos.d/_copr_ryanabx-cosmic-epoch.repo && \
    rpm-ostree install cosmic-desktop

# ──────────────────────────────────────────────
# Build script (packages, theming, fonts)
# ──────────────────────────────────────────────
RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    /ctx/build.sh

### LINTING
RUN bootc container lint
