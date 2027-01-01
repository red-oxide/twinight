+++
title = "twinight"
description = "Base24 color schemes for Nix, each with a light and a dark variant, and the modules that color your apps with them."
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

[Base24](https://github.com/tinted-theming/base24) color schemes for Nix, named
for the twi-night doubleheader, which starts in daylight and ends under the
lights: every theme has a light and a dark variant. Pick one in your NixOS or
Home Manager configuration, and twinight colors your terminal, your editor, your
GTK and Qt apps and your boot splash with it.

- **Thirteen themes, twenty-six schemes**, each accent tested for 4.5:1 contrast
  on the background. See them all on the [themes](@/themes/_index.md) page.
- **One module** for NixOS and Home Manager that selects a theme and exposes
  its colors to the rest of your configuration.
- **Application colors** for kitty, Helix, fish, starship, git, bat, eza,
  ripgrep, yazi, niri, mpv, zathura, imv and more, with
  [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules)
  modules that apply them.
- **GTK 3, GTK 4, libadwaita, Qt 5 and Qt 6** apps in the theme's colors, with
  icon, font and cursor themes.
- **A boot splash** in the theme's colors, a GtkSourceView scheme and a
  recolored NixOS logo.
- **A library** of format converters: YAML, JSON, SCSS, QML and SVG.

{{ <schemes names="birdland, spangled-light, harbor" link="themes/" /> }}

## Get started

The [guide](@/guide/_index.md) goes from adding the flake to a fully themed
desktop: [install it](@/guide/install.md), [pick a theme](@/guide/module.md),
then color your [apps](@/guide/apps.md), [GTK and Qt](@/guide/toolkits.md) and
your [boot splash](@/guide/recolors.md), or
[bring your own theme](@/guide/custom.md). The
[reference](@/reference/_index.md) has every function and option.

The source is at
[github.com/red-oxide/twinight](https://github.com/red-oxide/twinight), under the
MIT License.
