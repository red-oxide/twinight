+++
title = "Color your apps"
description = "Each program's colors as Nix, and nix-wrapper-modules modules that apply them."
weight = 3
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

twinight has color settings for these programs, each in that program's own
format:

- **Terminals**: kitty, foot, Alacritty, Ghostty and WezTerm
- **Desktop**: niri, Hyprland, hyprlock, swaylock, Waybar, fuzzel, mako, imv,
  mpv and zathura
- **Shell**: fish, starship, tmux, btop, bat, eza, ripgrep, git, yazi and
  macchina
- **Editors**: Helix and GtkSourceView

plus GTK and Qt (see [GTK and Qt apps](@/guide/toolkits.md)).

They use all 24 colors: `base10` and `base11`, the darker backgrounds, for the
chrome around the content, like popups, menus, inactive tabs and status bars,
and `base12`–`base17`, the bright accents, for bright ANSI colors, diagnostics,
diffs and focus indicators.

## With nix-wrapper-modules

For every program but macchina, GtkSourceView and Waybar, `wrapperModules.<program>`
sets those colors on the matching
[nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules)
wrapper. Import it and pick a theme:

```nix
inputs.nix-wrapper-modules.wrappers.kitty.wrap {
  inherit pkgs;
  imports = [ inputs.twinight.wrapperModules.kitty ];
  base24.theme = "harbor";
  base24.opacity = 0.95;
}
```

`base24.theme` is a bundled theme's name or a theme's attrset, so a wrapper can
follow the [module's](@/guide/module.md) choice:

```nix
base24.theme = config.lib.base24.colors;
```

Three wrappers have an extra option:

| Option | Wrappers | Does |
| ------------------ | --------------- | ---------------------------------------------------------- |
| `base24.opacity` | kitty, foot, Alacritty, Ghostty, WezTerm, zathura | the background's opacity; below 1 it's left to the compositor |
| `base24.widgets` | hyprlock | add a themed background and input field (default `true`); the `$base00`–`$base17` variables are always set |
| `base24.transparent` | helix | leave the background to the terminal |

The Helix and btop wrappers add the theme as `base24` and select it, at default
priority, so you can still pick another. The Hyprland and tmux wrappers put
their colors at the start of the config (`configFile` and `configBefore`), so
your own lines after them win. For Hyprland, give your config as lines: a path
can't be merged. Waybar has no wrapper for now, because nix-wrapper-modules'
Waybar wrapper doesn't pass its `style.css` on to Waybar; use `apps.waybar` in
your own stylesheet. twinight doesn't depend on
nix-wrapper-modules: the modules only set the wrappers' own options.

## As plain Nix

Each program's settings are also a function from a theme in
`lib.base24.apps`, for Home Manager options or a config file of your own:

```nix
{ inputs, ... }:
let
  base24 = inputs.twinight.lib.base24;
in
{
  programs.kitty.settings = base24.apps.kitty base24.themes.harbor;
}
```

`apps.helix` takes `{ theme, transparent ? false }` and `apps.zathura`
`{ theme, opacity ? 1.0 }`; the rest take the theme alone. Programs that use the
terminal's 16 colors, like bat's `base16` theme, follow kitty's palette.
