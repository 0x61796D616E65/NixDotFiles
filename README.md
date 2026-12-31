# NixOS Desktop Dotfiles

My personal NixOS desktop configuration and dotfiles.

A minimal, customized desktop environment built around NixOS, Hyprland, and Noctalia.

## Screenshots

![Home screen](Screenshots/home1.png)

![Home screen](Screenshots/home2.png)

![Home screen](Screenshots/home3.png)

![Home screen](Screenshots/home4.png)

## Setup

| Component | Choice |
|---|---|
| OS | NixOS |
| Window Manager | Hyprland |
| Desktop Shell | Noctalia |
| Login Manager | Noctalia Greeter |
| Terminal | foot |
| Shell | Zsh |
| File Manager | Luciole |
| Text Editor | Helix |

## Repository Structure

Each directory inside `dotfiles/` is an independent GNU Stow package.

The directory structure inside each package mirrors its target location in your home directory.

For example:

```text
dotfiles/
├── helix/
│   └── .config/
│       └── helix/
│           └── config.toml
└── wallpapers/
    └── Documents/
        └── Wallpapers/
            ├── wallpaper1.png
            └── wallpaper2.png
```

Stow creates symlinks, allowing you to manage your configurations directly from this repository.

## Installation

### 1. Install NixOS

Install a minimal NixOS system.

Make sure Git and GNU Stow are available. You can install them temporarily with:

```bash
nix-shell -p git stow
```

### 2. Clone the repository

```bash
git clone https://github.com/0x61796D616E65/NixDotFiles.git
cd NixDotFiles
```

### 3. Deploy dotfiles with GNU Stow

Navigate to the dotfiles directory:

```bash
cd dotfiles
```

You can deploy individual packages depending on what you want.

**Install only Helix:**

```bash
stow -v -t ~ helix
```

**Install only Hyprland:**

```bash
stow -v -t ~ hypr
```

**Install only Zsh:**

```bash
stow -v -t ~ zsh
```

**Install wallpapers:**

```bash
stow -v -t ~ wallpapers
```

This creates the wallpapers directory at:

```text
~/Documents/Wallpapers/
```

**Install everything, including wallpapers:**

```bash
stow -v -t ~ */
```

You don't have to install everything. Pick whichever packages you need.

### 4. Managing packages

GNU Stow makes it easy to manage your configurations.

```bash
# Preview changes without creating symlinks
stow -n -v -t ~ helix

# Install a package
stow -v -t ~ helix

# Remove a package's symlinks
stow -D -v -t ~ helix

# Recreate package symlinks
stow -R -v -t ~ helix
```

**Important:** Back up existing configuration files before deploying packages. Stow will report conflicts rather than overwrite existing files.

### 5. Configure NixOS

The `nixos/` directory contains the system configuration.

Before applying it, review the configuration and adjust:

- Username and home directory.
- Hardware-specific settings.
- Disk and bootloader configuration.
- Machine-specific paths and options.

In particular, do not blindly replace your existing `hardware-configuration.nix` with one from another machine.

After adapting the configuration, rebuild NixOS using:

```bash
sudo nixos-rebuild switch
```

Reboot if necessary:

```bash
sudo reboot
```

## Philosophy

- Minimal and clean.
- Declarative system configuration.
- Simplicity over unnecessary complexity.
- Control over application configurations.
- Symlink-based dotfile management with GNU Stow.
- Reproducible and maintainable setup.
