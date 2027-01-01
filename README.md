<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

<p align="center"><img src="./assets/icon.svg" width="128" height="128" alt=""></p>

# twinight

Formerly base24-themes. Named for the twi-night doubleheader, which starts in
daylight and ends under the lights: every theme has a light and a dark variant.

[Base24](https://github.com/tinted-theming/base24) color schemes for Nix, with a
small library of format converters and a module for NixOS and Home Manager.

**[twinight.red-oxide.org →](https://twinight.red-oxide.org)**, the themes and
a guide to using them.

**[Usage & configuration options →](./docs/usage.md)**

**[Theme gallery →](./docs/gallery.md)**

## Features

- **Bundled themes**, each with a dark variant and a `-light` one:
  [`birdland`](./docs/birdland.md), [`spangled`](./docs/spangled.md),
  [`eastern-shore`](./docs/eastern-shore.md),
  [`blue-crab`](./docs/blue-crab.md), [`harbor`](./docs/harbor.md),
  [`red-oxide`](./docs/red-oxide.md), [`twinight`](./docs/twinight.md),
  [`scorecard`](./docs/scorecard.md), [`rain-delay`](./docs/rain-delay.md),
  [`cactus`](./docs/cactus.md), [`grapefruit`](./docs/grapefruit.md),
  [`barnstorm`](./docs/barnstorm.md) and [`blue-ridge`](./docs/blue-ridge.md).
  Every accent reaches 4.5:1 contrast on the background, and `nix flake check`
  tests it. Every file in `themes/` is picked up automatically.
- **The tinted-theming gallery**: `lib.base24.tinted.<name>` has all of
  [tinted-theming's](https://tinted-theming.github.io/tinted-gallery/) Base16
  and Base24 schemes, over 500, to use as a custom theme. They're regenerated
  weekly and kept apart from the bundled themes.
- **Format converters**: `toYaml` (tinted-theming scheme format), `toJson`,
  `toScss`, `toQml`, `toSvg` (the palette preview images) and `toCardSvg` (the
  gallery cards).
- **Application colors**: `apps.<program>` gives each program's color
  settings as a Nix attrset: terminals (kitty, foot, alacritty, ghostty,
  wezterm), the desktop (niri, Hyprland, hyprlock, swaylock, waybar, fuzzel,
  mako, imv, mpv, zathura), the shell (fish, starship, tmux, btop, bat, eza,
  ripgrep, git, yazi, macchina), editors (Helix, GtkSourceView) and CAD
  (FreeCAD, ConstructCraft). And `wrapperModules.<app>` (all but macchina,
  gtksourceview, waybar and the CAD apps) applies
  them to a
  [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules)
  wrapper with one `base24.theme` option.
- **GTK and Qt apps**: `nixosModules.toolkits` colors GTK 3, GTK 4, libadwaita,
  Qt 5 and Qt 6 apps (`base24.gtk.enable`, `base24.qt.enable`).
- **Boot splash and recolors**: `nixosModules.plymouth` adds a Plymouth theme in
  the theme's colors with a turning logo (`base24.plymouth.enable`),
  `nixosModules.gtksourceview` a `base24` style scheme for GtkSourceView 3, 4
  and 5 (`base24.gtksourceview.enable`), and `nixosModules.nixos-icons` recolors
  the NixOS snowflake in the theme's blues and cyans
  (`base24.nixosIcons.enable`).
- **Validation**: themes are checked for missing or malformed colors, and
  `nix flake check` verifies every bundled theme.
- **Module**: one module for NixOS and Home Manager that exposes the selected
  theme as `config.lib.base24`.

## Installation

Add `twinight` as an input in your `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    twinight.url = "github:red-oxide/twinight";
  };

  outputs = { self, nixpkgs, twinight, ... }: {
    # Your flake outputs...
  };
}
```

`github:red-oxide/twinight` follows master. To pin a release, use its tag, such
as `github:red-oxide/twinight/v26.0.0`; see the [changelog](./CHANGELOG.md).

## Development

```sh
nix flake check   # run the tests (also run in CI on every push and pull request)
nix fmt           # format
just update       # move the pins (tack), or `just update nixpkgs` for one
```

The flake has no inputs: nixpkgs, devfmt and tack are pinned with
[tack](https://github.com/manic-systems/tack) in `.tack/pins.toml`, and CI
updates the lock daily. Using the flake doesn't need tack.

```
lib/
  default.nix        library entry point (`lib.base24`)
  core.nix           validation, fallbacks, color access
  themes.nix         loads themes/
  gallery.nix        generates docs/gallery.md
  formats/           one file per exporter: yaml, json, scss, qml, svg, card
  apps/              one file per program's color settings (`lib.base24.apps`)
wrappers/            one nix-wrapper-modules module per program
nix/                 flake-parts glue, loaded automatically
  lib.nix            exports lib.base24
  module.nix         NixOS / Home Manager module
  toolkits.nix       NixOS module for GTK and Qt apps
  recolors.nix       NixOS modules for Plymouth, GtkSourceView and nixos-icons
  wrappers.nix       exports wrapperModules
  checks.nix         turns tests/ into `nix flake check`
tests/               one suite per area, plus shared fixtures
themes/              one file per theme
previews/            generated SVG previews (and cards/ for the gallery)
docs/                usage guide, theme pages and the gallery
site/                twinight.red-oxide.org (Zola, with rivet as a submodule)
.tack/               pins: pins.toml is ours, tack writes the rest
```

To add a format, create `lib/formats/<name>.nix` (it receives `{ lib, core }`
and returns a `theme -> string` function), register it in `lib/default.nix` and
add a test to `tests/formats.nix`.

To add a program, create files named after it; each directory picks up every
file in it, so nothing needs registering:

- `lib/apps/<name>.nix`: receives `{ lib, core, hex, rgb }` and returns a
  function from a theme to the program's settings.
- `tests/apps/<name>.nix`: its tests.
- `wrappers/<name>.nix`, for a program with a nix-wrapper-modules wrapper:
  receives `{ lib, base24, opacity }` and returns
  `{ extraOptions ? { }, apply }`, where `apply theme cfg` is the wrapper's
  config. Toolkits (`gtk`, `qtct`) have none.

A check fails if a program has no tests or a wrapper has no colors.

A new bundled theme also needs a page on the website,
`site/content/themes/<name>.md`; copy another theme's and change its front
matter. `nix flake check` fails without it. The site itself:

```sh
just site-serve   # http://127.0.0.1:1111
just site-build   # into site/public
```

## License

MIT. See [LICENSE](./LICENSE).
