# NixOS Desktop Dotfiles

My personal NixOS desktop configuration and dotfiles.

A minimal, customized desktop environment built around NixOS, Hyprland, and Noctalia.

## Screenshots

![Home screen](Screenshots/home1.png)

![Home screen](Screenshots/home2.png)

![Home screen](Screenshots/home3.png)

![Home screen](Screenshots/home4.png)

## Setup


| Component      | Choice           |
| -------------- | ---------------- |
| OS             | NixOS            |
| Window Manager | Hyprland         |
| Desktop Shell  | Noctalia         |
| Login Manager  | Noctalia Greeter |
| Terminal       | foot (obv)       |
| Shell          | Zsh              |
| File Manager   | Luciole          |
| Text Editor    | Helix            |

## Installation

### 1. Install NixOS

Install a minimal NixOS system without a desktop environment.

Make sure Git is available, or install it temporarily if necessary.

### 2. Clone this repository

```bash
git clone https://github.com/0x61796D616E65/NixDotFiles/.git
cd NixDotFiles
```

### 3. Copy the NixOS configuration

Back up your existing configuration:

```bash
sudo cp /etc/nixos/configuration.nix /etc/nixos/configuration.nix.bak
```

Copy the repository configuration:

```bash
sudo cp configuration.nix /etc/nixos/configuration.nix
```

### 4. Copy desktop configurations

Copy Hyprland, Noctalia, and the other application configurations into `~/.config`:

```bash
mkdir -p ~/.config

cp -r hypr noctalia foot helix ~/.config/

cp zsh/.zshrc ~/
```

Exclude the `screenshots` and 'wallpapers' directories.

### 5. Adjust system-specific settings

Before rebuilding, review `configuration.nix` and update:

- Username and home directory.
- Hardware-specific settings.
- Disk and bootloader configuration.
- Machine-specific paths and options.

### 6. Rebuild NixOS

```bash
sudo nixos-rebuild switch
```

Reboot to start your new desktop environment:

```bash
sudo reboot
```

## Philosophy

- Minimal and clean.
- Declarative system configuration.
- Simplicity over unnecessary complexity.
- Control over application configurations.
- Reproducible and maintainable setup.
