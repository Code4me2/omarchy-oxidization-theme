# Oxidization

A dark Omarchy theme inspired by Rust the language and rust the physical
phenomenon: blackened iron surfaces, ferric reds, hot oxide orange, muted steel,
and small verdigris accents.

## Preview

![Oxidization desktop with a rust-chain wallpaper and warm terminal colors](preview.png)

Personal information in the screenshot has been redacted.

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

Omarchy does not execute Lua from Git-installed themes, and registry installs
omit the optional preset. Clone the source separately, review the preset, and
install it only as trusted user configuration:

```sh
git clone https://github.com/Code4me2/omarchy-oxidization-theme
install -Dm644 \
  omarchy-oxidization-theme/extras/hypr/oxidization.lua \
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

The eight backgrounds are named `oxidation-1` through `oxidation-8`, keeping
their original image formats, with `oxidation-1.webp` as the default. The three
newest additions were copied from recent Gemini-generated downloads.

The repository owner has confirmed that the wallpapers are permitted for
distribution with this theme. Wallpaper permissions are separate from the
theme's MIT license; see [WALLPAPERS.md](WALLPAPERS.md) for provenance and credits.

## Install and apply

```sh
omarchy theme install https://github.com/Code4me2/omarchy-oxidization-theme
```

To reapply an already installed copy:

```sh
omarchy theme set Oxidization
```

## License

Original theme configuration, the optional compositor preset, and documentation
are available under the [MIT License](LICENSE).

Wallpapers and third-party artwork visible in the screenshot are **not**
relicensed under MIT. Their original rights remain in force; see
[WALLPAPERS.md](WALLPAPERS.md) before redistribution.
