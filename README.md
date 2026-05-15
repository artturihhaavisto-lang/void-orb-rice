# Void Orb Rice

Standalone CachyOS Hyprland + Quickshell rice. It does not modify your live desktop config unless you manually source the Hyprland snippet.

The look is intentionally stark: pure black, a sparse blinking ASCII starfield, and a centered sketched prompt that acts as app launcher, URL opener, and web search bar.

## Packages

```bash
sudo pacman -S quickshell hyprland qt6-declarative qt6-svg xdg-utils desktop-file-utils gtk3 python ttf-jetbrains-mono ttf-iosevka-nerd
```

Optional font:

```bash
paru -S ttf-commit-mono
```

Recommended prompt font order:

1. JetBrains Mono
2. Iosevka
3. Commit Mono

## Preview

From the project directory:

```bash
qs -p ~/void-orb-rice/quickshell --no-duplicate
```

Stop it:

```bash
qs kill
```

## Install Into A Namespaced Config

```bash
~/void-orb-rice/install.sh
qs -p ~/.config/void-orb-rice/quickshell --no-duplicate
```

This copies files to `~/.config/void-orb-rice`. It does not overwrite `~/.config/hypr` or `~/.config/quickshell`.

## Optional Hyprland Snippet

After installing, manually add this to your Hyprland config only when you want the rice active:

```ini
source = ~/.config/void-orb-rice/hypr/void-orb.conf
```

Or copy the relevant lines from `hypr/void-orb.conf`.

Recommended binds:

```ini
bind = SUPER, SPACE, exec, qs -p ~/.config/void-orb-rice/quickshell --no-duplicate
bind = SUPER SHIFT, R, exec, pkill quickshell; qs -p ~/.config/void-orb-rice/quickshell --no-duplicate
bind = SUPER, RETURN, exec, kitty
```

## Launcher Behavior

The prompt defaults to `hi`.

- App match: type an installed app name, then press Enter.
- URL: type `https://archlinux.org`, then press Enter.
- Domain: type `archlinux.org`, then press Enter.
- Search: type unmatched text, then press Enter.

Searches use DuckDuckGo:

```text
https://duckduckgo.com/?q=
```

## Visual Tuning

Main layout values are in `quickshell/shell.qml`.

- Prompt position: `SketchPrompt` `x` and `y`
- Prompt size: `SketchPrompt` `width` and `height`
- Star density: `Starfield.starCount`

Keep the design monochrome:

```text
background: #000000
text:       #ffffff
outline:    #e8e8e8 / #f2f2f2
dim stars:  #8a8a8a
```

Avoid blur, shadows, gradients, docks, panels, and wallpaper texture.

## Testing

```bash
~/void-orb-rice/quickshell/scripts/list-desktop-apps | head
~/void-orb-rice/quickshell/scripts/void-launch --query "cachyos hyprland quickshell"
qs -p ~/void-orb-rice/quickshell --no-duplicate
```

Visual checks:

- screen is pure black
- no panel, icons, title bars, blur, shadows, gradients, or widgets
- sparse ASCII stars blink slowly and independently
- prompt has a hand-drawn outline and white text
- prompt remains above stars

## Troubleshooting

If Quickshell does not start:

```bash
qs --help
qs -p ~/void-orb-rice/quickshell -v
```

If app launching fails:

```bash
update-desktop-database ~/.local/share/applications /usr/share/applications
gtk-launch org.wezfurlong.wezterm.desktop
```

If fonts are missing:

```bash
fc-match "JetBrains Mono"
sudo pacman -S ttf-jetbrains-mono
```

If the rice competes with Waybar, disable Waybar in your own Hyprland session or keep it hidden. This project intentionally does not manage Waybar.
