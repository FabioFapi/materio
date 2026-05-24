# Materio 🎨

**Materio** è una custom bootc image basata su [Aurora](https://getaurora.dev/) (Fedora Atomic) con:

- 🖥️ **COSMIC Desktop** — il nuovo DE di System76, scritto in Rust
- 🎨 **Estetica Material Design** — icone Papirus, font Google (Roboto, Noto), palette Material You
- ⚡ **Driver Nvidia** inclusi (base Aurora-Nvidia)
- 🛠️ **Developer tools** preinstallati (git, neovim, btop, ripgrep, starship...)
- 🔒 **Immagine firmata** con cosign

## Come installare

Se sei già su una distro bootc (Fedora Atomic, Bazzite, Bluefin, Aurora...):

```bash
sudo bootc switch ghcr.io/<tuo-username>/materio:latest
```

Poi riavvia. Al prossimo boot sarai su Materio.

## Come buildare localmente

Assicurati di avere `just` e `podman` installati.

```bash
# Build dell'immagine container
just build

# Build ISO installer
just build-iso

# Build QCOW2 (per VM)
just build-qcow2
```

## Struttura della repo

```
materio/
├── Containerfile          # Definisce l'immagine (FROM + RUN)
├── Justfile               # Comandi locali (build, ISO, VM)
├── build_files/
│   └── build.sh           # Script di personalizzazione (pacchetti, temi)
├── disk_config/
│   └── iso.toml           # Config per build ISO
└── .github/workflows/
    └── build.yml          # CI/CD → pubblica su GHCR ad ogni push
```

## Personalizzazione

Vuoi aggiungere pacchetti? Modifica `build_files/build.sh`.  
Vuoi cambiare immagine base? Modifica la riga `FROM` nel `Containerfile`.

## Crediti

Basato su [ublue-os/image-template](https://github.com/ublue-os/image-template)  
COSMIC Desktop: [System76/cosmic-epoch](https://github.com/pop-os/cosmic-epoch)  
Icone: [Papirus Development Team](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme)
