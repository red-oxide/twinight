+++
title = "GTK and Qt apps"
description = "Color every GTK 3, GTK 4, libadwaita, Qt 5 and Qt 6 app, with icon, font and cursor themes."
weight = 4
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

GTK and Qt colors are settings for every app built on them, so they come as a
NixOS module rather than a wrapper: `nixosModules.toolkits`. It imports the
[theme module](@/guide/module.md) and follows `base24.theme`.

```nix
{ inputs, pkgs, ... }:
{
  imports = [ inputs.twinight.nixosModules.toolkits ];

  base24 = {
    theme = "harbor";
    gtk.enable = true;
    qt.enable = true;

    toolkits = {
      iconTheme = { name = "Papirus-Dark"; package = pkgs.papirus-icon-theme; };
      font = { name = "Inter"; size = 11; };
      monospaceFont = { name = "JetBrains Mono"; size = 11; };
      cursorTheme = { name = "Adwaita"; size = 24; };
    };
  };
}
```

| Option              | Default | Colors                                 |
| ------------------- | ------- | -------------------------------------- |
| `base24.gtk.enable` | `false` | GTK 3, GTK 4 and libadwaita apps       |
| `base24.qt.enable`  | `false` | Qt 5 and Qt 6 apps, with Fusion style  |

The `toolkits` settings are optional. Each is `{ name; package ? null; }`, plus
`size` for fonts and cursors, and a package given is installed:

| Option                          | Default size | Used by                                |
| ------------------------------- | ------------ | -------------------------------------- |
| `base24.toolkits.iconTheme`     |              | GTK and Qt                             |
| `base24.toolkits.font`          | 11           | GTK and Qt (Qt's `general` font)       |
| `base24.toolkits.monospaceFont` | 11           | GTK (dconf) and Qt (Qt's `fixed` font) |
| `base24.toolkits.cursorTheme`   | 24           | GTK                                    |

## What it sets

- **GTK 3 and plain GTK 4**: a theme named `base24`,
  [adw-gtk3](https://github.com/lassekongo83/adw-gtk3) in the theme's variant
  with its colors, selected in `/etc/xdg/gtk-3.0/settings.ini`,
  `/etc/xdg/gtk-4.0/settings.ini` and the system dconf database, which GTK
  reads instead on Wayland.
- **libadwaita** ignores themes, so each user's `~/.config/gtk-4.0/gtk.css`
  links to the colors as CSS variables.
- **Qt**: `qt.platformTheme = "qt5ct"`, which qt6ct answers to as well, and each
  user's `qt5ct.conf` and `qt6ct.conf` link to a config with Fusion and the
  theme's palette.

The links in your home directory are made by systemd-tmpfiles when you log in,
and point at `/etc/xdg/base24`, so a theme change needs no new links; restart an
app to see it.

> [!IMPORTANT]
> A file that's already there is left alone. Remove your own `gtk-4.0/gtk.css`,
> `qt5ct.conf` or `qt6ct.conf`, or one left by Home Manager or Stylix, so the
> link can be made. Your own dconf settings win over the system database too;
> clear them with `dconf reset /org/gnome/desktop/interface/gtk-theme` and
> `dconf reset /org/gnome/desktop/interface/color-scheme`.

Because the Qt configs link to a read-only file, qt5ct and qt6ct can show your
settings but not save them.
