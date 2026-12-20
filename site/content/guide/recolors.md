+++
title = "Boot splash and recolors"
description = "A Plymouth splash in the theme's colors, a GtkSourceView scheme and a recolored NixOS logo."
weight = 5
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

Three NixOS modules color what sits outside apps' own settings. Each imports the
[theme module](@/guide/module.md) and follows `base24.theme`, and each is off
until you turn it on:

```nix
{ inputs, ... }:
{
  imports = [
    inputs.twinight.nixosModules.plymouth
    inputs.twinight.nixosModules.gtksourceview
    inputs.twinight.nixosModules.nixos-icons
  ];

  base24 = {
    theme = "harbor";
    plymouth.enable = true;
    gtksourceview.enable = true;
    nixosIcons.enable = true;
  };
}
```

## Boot splash

`base24.plymouth.enable` turns on Plymouth with a theme named `base24`: the
theme's background, a logo turning while the system boots, and prompts, like
the disk password, in the theme's text color.

| Option                     | Default            | Description                                                      |
| -------------------------- | ------------------ | ---------------------------------------------------------------- |
| `base24.plymouth.enable`   | `false`            | the splash                                                       |
| `base24.plymouth.logo`     | the NixOS snowflake | the image in the middle                                         |
| `base24.plymouth.animated` | `true`             | turn the logo; turn off for a logo that looks wrong rotated      |

## GtkSourceView

`base24.gtksourceview.enable` installs a `base24` style scheme for GtkSourceView
3, 4 and 5, for the editors built on it, like GNOME Text Editor and gedit. Pick
`base24` in the editor's style settings.

## NixOS logo

`base24.nixosIcons.enable` recolors the NixOS snowflake from `nixos-icons` in
the theme's blues and cyans, wherever it's shown, the boot splash's default
logo included. It rebuilds `nixos-icons`, a small package, through an overlay.
