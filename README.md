# Dotfiles

Personal Hyprland setup for Arch Linux.

## Screenshots

Hyprland with a macOS-style menu bar, rounded windows and the master layout:

![Desktop](screenshots/desktop.png)

## Install (quick)

```bash
# clone anywhere
git clone https://github.com/xaccefy/archdot.git
cd archdot
chmod +x install.sh
./install.sh
```

Run as a normal user (with `sudo`), never as root.

### Useful options

```bash
./install.sh --dry-run            # preview actions
./install.sh --skip-packages      # config only
./install.sh --skip-aur           # skip AUR packages
./install.sh --skip-services      # skip service enablement
./install.sh --skip-shell         # skip default shell change
./install.sh --enable-ly          # enable ly display manager
./install.sh --replace-conflicts  # replace known conflicting packages when needed
```

## What gets installed

- Hyprland + core tools (`hypr`, `waybar`, `rofi`, `mako`, `wlogout`, `swappy`)
- Terminal/shell setup (`foot`, `ghostty`, `alacritty`, `wezterm`, `zsh`, `fish`, `starship`, prompt env)
- Appearance (`gtk-3.0`, `gtk-4.0`, `fastfetch`, `wallpapers`)
- Utility scripts
- Optional AUR tools (`yay` helper, `helium-browser-bin, grimblast-git`, `webcord`, `caffeine-ng`, `wlogout`, `awww`)

## Install behavior

- Installs official packages with `pacman -Syu --needed` and AUR packages with `yay`
- Links config folders into `~/.config`
- Links shell files to `~/.zshrc` and `~/.zshenv`
- Deploys GTK3 config as files (with home-specific bookmark paths)
- Copies default wallpaper to `~/Pictures/default.png` if missing
- Uses the saved laptop and USB-C rules in `hypr/lua/monitor.lua`. Review them before starting on another machine.
- Optionally enables `NetworkManager`, `bluetooth`, power profiles and optionally `ly@tty2.service`
- Sets `zsh` as default shell unless `--skip-shell`

## Desktop controls

- Click the Arch logo or press Super + Space to open Rofi. Right-click it for keyboard shortcuts.
- Super + P opens the screenshot menu. Edit opens Swappy. Print copies an area.
- Super + B toggles the bar. Super + Shift + B regenerates and reloads it.
- Scroll over the workspace numbers to switch. Click the centered app name to pick a window in Rofi.
- Super + S swaps a window with the main one. Super + V moves the main area. Super + Shift + V moves it back.
- Hover over the chip icon for CPU, temperature, memory and swap.
- Click the speaker to mute, scroll to adjust volume or right-click for the mixer.
- Click the battery to show the time estimate.
- Super + N toggles Do Not Disturb.
- Super + Shift + G toggles flat mode: no gaps and square corners.
- Click the clock to hide or show the date.
- Super + Ctrl + H lists shortcuts. Super + Ctrl + W cycles wallpapers.
- Search for “Lock screen accent” to select a color or return to DWM cyan.
- Super + X opens the logout panel. WezTerm uses Ctrl + A as the leader and tmux uses Ctrl + B.

## Maintaining the rice

Edit `waybar/configs/config.jsonc` and `waybar/styles/style.css`. The user service renders the top-level copies before start and reload. Use `journalctl --user -u waybar -b` for logs. Mako, the Foot socket and Waybar are enabled through the graphical session. D-Bus prefers Mako when Dunst is also installed. The optional CPU blend setting needs permission to change the Intel maximum performance percentage. Profile changes are verified and failed changes are rolled back.

The installer deploys desktop entries, the cursor defaults and GTK and Qt settings. It preserves an existing shell alias file and Helium flags. The desktop, bar, menus and terminals use JetBrainsMono Nerd Font (ttf-jetbrains-mono-nerd). Sizes are set for a 1920x1080 panel at scale 1. Private restore archives can also include local font faces. Zed uses the Gruber Darker and VSCode Icons extensions. The optional Intel-specific Zed wrapper is local to the laptop.

Use `./install.sh --skip-packages --skip-services --skip-shell` to deploy configuration into a prepared home. Keep the extracted folder in place because the installer links to it. Review the app and service choices before running the full system installer.

## Verify

```bash
readlink -f ~/.config/hypr
ls -la ~/.config/hypr
hyprctl version
```

If `~/.config/hypr` is not a symlink to the repo path, rerun `./install.sh`.

## Manual restore (optional)

```bash
cd archdot
./install.sh --skip-packages
```

Or manually link a few key directories:

```bash
ln -sfn "$PWD/hypr" "$HOME/.config/hypr"
ln -sfn "$PWD/waybar" "$HOME/.config/waybar"
ln -sfn "$PWD/rofi" "$HOME/.config/rofi"
ln -sfn "$PWD/zsh/.zshrc" "$HOME/.zshrc"
ln -sfn "$PWD/zsh/.zshenv" "$HOME/.zshenv"
```

## Restore path (if needed)

Any previous config directories are backed up under:

```bash
~/.config/dotfiles-backups/<timestamp>/
```
