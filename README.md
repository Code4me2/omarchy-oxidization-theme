# Oxidization

A dark Omarchy theme inspired by Rust the language and rust the physical
phenomenon: blackened iron surfaces, ferric reds, hot oxide orange, muted steel,
and small verdigris accents.

## Palette

- Background: `#1b1110`
- Foreground: `#e8d4c7`
- Accent: `#ce5f38`
- Focused-window glow: `#dea584` (GitHub Linguist's Rust color)
- Selection: `#4b2420`
- Patina: `#6f9d98`

The semantic palette in `colors.toml` is the source of truth. Omarchy generates
terminal, shell, Hyprland, editor, and application colors from it.

## Optional compositor preset

`extras/hypr/oxidization.lua` adds a soft Rust-colored glow to the focused
window, removes the hard Hyprland border, and sets inactive-window opacity to
`0.88`. It checks the active theme name and has no effect under other themes.

Omarchy does not execute Lua from Git-installed themes. Review and install the
preset as trusted user configuration:

```sh
install -Dm644 \
  ~/.config/omarchy/themes/oxidization/extras/hypr/oxidization.lua \
  ~/.config/hypr/oxidization.lua
```

Then load it from `~/.config/hypr/looknfeel.lua` after Omarchy's defaults:

```lua
require("hypr.oxidization")
```

Validate the resulting Hyprland configuration:

```sh
hyprctl reload
hyprctl configerrors
```

## Wallpapers

The six backgrounds were copied from `~/Downloads/rust-{1..6}` when this theme
was created. `1-rust-crab.jpeg` is ordered first as the default because it
combines the Rust mascot with reclaimed, oxidized machinery.

The wallpaper images are licensed for redistribution; retain their applicable
source and license information when publishing or repackaging the theme.

## Apply

```sh
omarchy theme set Oxidization
```
