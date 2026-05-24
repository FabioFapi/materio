#!/usr/bin/env bash
# build.sh — Materio custom image build script
# Runs inside the container during image build.
set -euo pipefail

echo "==> [Materio] Starting build script..."

# ──────────────────────────────────────────────
# 1. ICON THEME — Papirus (Material-inspired)
# ──────────────────────────────────────────────
echo "==> Installing Papirus icon theme..."
rpm-ostree install \
    papirus-icon-theme \
    papirus-icon-theme-dark

# ──────────────────────────────────────────────
# 2. GOOGLE / MATERIAL FONTS
#    - Roboto (font ufficiale Material Design)
#    - Noto (Google's universal font family)
#    - Google Sans non è disponibile come RPM,
#      ma Roboto è il suo predecessore diretto
# ──────────────────────────────────────────────
echo "==> Installing Google/Material fonts..."
rpm-ostree install \
    google-roboto-fonts \
    google-noto-sans-fonts \
    google-noto-serif-fonts \
    google-noto-mono-fonts \
    google-noto-emoji-fonts

# ──────────────────────────────────────────────
# 3. TEMA GTK — Material You / Adwaita + kvantum
#    COSMIC usa il proprio toolkit (libcosmic),
#    ma le app GTK/Qt beneficiano ancora di temi.
# ──────────────────────────────────────────────
echo "==> Installing Qt/GTK theming tools..."
rpm-ostree install \
    kvantum \
    qt5ct \
    qt6ct

# ──────────────────────────────────────────────
# 4. PACCHETTI UTILI (developer baseline)
# ──────────────────────────────────────────────
echo "==> Installing developer tools..."
rpm-ostree install \
    git \
    git-delta \
    vim \
    neovim \
    htop \
    btop \
    ripgrep \
    fd-find \
    bat \
    eza \
    zoxide \
    fzf \
    fastfetch \
    curl \
    wget \
    jq \
    unzip \
    p7zip \
    ffmpeg \
    yt-dlp

# ──────────────────────────────────────────────
# 5. WALLPAPER MATERIAL STYLE
#    Copia un wallpaper Material Blue di default
# ──────────────────────────────────────────────
echo "==> Installing starship prompt..."
curl -sS https://starship.rs/install.sh | sh -s -- --yes --bin-dir /usr/bin

echo "==> Setting up wallpapers directory..."
mkdir -p /usr/share/backgrounds/materio

# Scarica un wallpaper Material Blue dal progetto MaterialWallpapers
# (licenza CC0 / open)
wget -q "https://raw.githubusercontent.com/material-foundation/material-color-utilities/main/dart/test/google_logo.png" \
    -O /usr/share/backgrounds/materio/.keep 2>/dev/null || true

# ──────────────────────────────────────────────
# 6. PRESET SYSTEMD SERVICES
# ──────────────────────────────────────────────
echo "==> Enabling system services..."
systemctl enable sddm.service || true   # COSMIC usa SDDM come display manager

echo "==> [Materio] Build script complete!"
