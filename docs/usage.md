<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

## Library

Everything lives at `lib.base24`: the functions, the bundled themes
(`lib.base24.themes.<name>`), their preview images
(`lib.base24.previews.<name>`) and gallery cards (`lib.base24.cards.<name>`),
and the gallery page (`lib.base24.gallery`). It is system-independent.

```nix
let
  base24 = inputs.twinight.lib.base24;
  theme = base24.themes.birdland;
in
{
  qml = base24.toQml theme;   # QML singleton
  yaml = base24.toYaml theme; # tinted-theming scheme
  json = base24.toJson theme;
  scss = base24.toScss theme;
  bg = base24.getColorHex theme "base00"; # "#0b0b0b"
}
```

| Function | Returns |
| ------------------------------------------------ | ------------------------------------------------------------------------------ |
| `normalizeTheme theme` | The theme with all 24 colors filled in and lowercased; throws on invalid input |
| `getColors theme` | An attrset of just the 24 colors |
| `getColor theme name` / `getColorHex theme name` | One color, without or with a leading `#` |
| `luminance hex` | WCAG relative luminance of a color, from 0 to 1 |
| `contrastRatio a b` | WCAG contrast ratio between two colors, from 1 to 21 |
| `toYaml`, `toJson`, `toScss`, `toQml` | The theme as a string in that format |
| `toSvg theme` | A preview image: palette swatches plus a highlighted code sample |
| `toCardSvg theme` | A gallery card: code sample, palette strip and system/variant tags |

`toQml` produces a `pragma Singleton` file. Register it in a `qmldir` next to
it, for example `singleton Theme 1.0 Theme.qml`.

The library needs only a nixpkgs `lib`, so it also works without flakes:

```nix
base24 = import "${twinight-source}/lib" { inherit (pkgs) lib; };
```

## Defining your own theme

A theme is a flat attrset of `base00`–`base17`, plus optional `name`, `author`
and `variant` (`"dark"` or `"light"`, default `"dark"`). Colors are six hex
digits **without** a leading `#`.

```nix
{
  name = "My Theme";
  author = "me";
  variant = "dark";
  base00 = "181818"; # background
  base01 = "282828";
  base02 = "383838";
  base03 = "585858";
  base04 = "b8b8b8";
  base05 = "d8d8d8"; # foreground
  base06 = "e8e8e8";
  base07 = "f8f8f8";
  base08 = "ab4642"; # red
  base09 = "dc9656"; # orange
  base0A = "f7ca88"; # yellow
  base0B = "a1b56c"; # green
  base0C = "86c1b9"; # cyan
  base0D = "7cafc2"; # blue
  base0E = "ba8baf"; # magenta
  base0F = "a16946"; # brown
  # Base24 extensions
  base10 = "101010"; # darker background (not lighter than base00)
  base11 = "0c0c0c"; # darkest background (not lighter than base10)
  base12 = "d0605c"; # bright red
  base13 = "fbd9a6"; # bright yellow
  base14 = "bbcf88"; # bright green
  base15 = "a3d5cd"; # bright cyan
  base16 = "9cc8da"; # bright blue
  base17 = "d3a9ca"; # bright magenta
}
```

Base16 themes (only `base00`–`base0F`) are accepted too. The missing colors fall
back to `base00` for `base10`/`base11` and to the matching normal color for
`base12`–`base17`.

To bundle a theme, add it as `themes/<name>.nix`. Its key is the file name, and
`name` defaults to it. Bundled themes must define all 24 colors and need a page
at `docs/<name>.md`, a preview image and a gallery card, and the gallery has to
be regenerated:

```sh
nix eval --raw .#lib.base24.previews.<name> > previews/<name>.svg
nix eval --raw .#lib.base24.cards.<name> > previews/cards/<name>.svg
nix eval --raw .#lib.base24.gallery > docs/gallery.md
```

`nix flake check` fails if the page is missing or if any generated file is
missing or out of date.

## Themes from the tinted-theming gallery

`lib.base24.tinted` holds every Base16 and Base24 scheme in
[tinted-theming/schemes](https://github.com/tinted-theming/schemes), the
collection behind the
[tinted gallery](https://tinted-theming.github.io/tinted-gallery/), keyed by its
file name there. Each is a theme attrset like the one above, so it goes wherever
a custom theme does:

```nix
# The module
base24.customTheme = inputs.twinight.lib.base24.tinted.gruvbox-dark-hard;

# A wrapper module
base24.theme = inputs.twinight.lib.base24.tinted.dracula;
```

`tinted.<name>` is the Base24 scheme when both systems have one (a Base16 scheme
gets twinight's fallbacks for `base10`–`base17`). `tinted.base16.<name>` and
`tinted.base24.<name>` pick one system, and `tinted.source` says which upstream
commit the data came from.

These are other people's schemes: they're kept apart from the bundled themes,
and twinight's contrast test doesn't apply to them. The data is
`tinted/schemes.json`, which `just tinted` regenerates from tinted-theming's
newest schemes; a workflow does that weekly.

## NixOS and Home Manager module

The same module is exported as `nixosModules.default` and `homeModules.default`
(also as `homeManagerModules.default`, the older name, which keeps working):

```nix
{ inputs, config, ... }: {
  imports = [ inputs.twinight.homeModules.default ];

  base24.theme = "birdland";
  # or: base24.customTheme = { base00 = "181818"; ... };

  # Use the colors anywhere in your configuration:
  # config.lib.base24.colors.base05     -> "d8d8d8"
  # config.lib.base24.getColorHex "base0D"
  # config.lib.base24.qml               -> QML singleton source
}
```

| Option | Default | Description |
| -------------------- | ------------ | --------------------------------------- |
| `base24.enable` | `true` | Expose the theme as `config.lib.base24` |
| `base24.theme` | `"birdland"` | A bundled theme name |
| `base24.customTheme` | `null` | An inline theme; overrides `theme` |

The module only exposes colors. It does not configure any applications itself;
for GTK and Qt apps, see [GTK and Qt apps](#gtk-and-qt-apps).

## Application colors

`lib.base24.apps` has each program's color settings, as a Nix attrset in that
program's own format. They use all 24 colors:

- **base10 and base11**, the darker backgrounds, for chrome around the content:
  popups, menus, inactive tabs and status bars, and the tab bar.
- **base12–base17**, the bright accents, for bright ANSI colors, diagnostics,
  diffs, headings, built-ins and focus indicators (the active tab, the focus
  ring, the selected menu item).

A Base16 theme gets base00 and the regular accents through the fallbacks, so it
looks like a plain base16 mapping.

| Function | Gives |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| `apps.kitty theme` | kitty.conf colors, including the 16-color palette |
| `apps.helix { theme, transparent ? false }` | A Helix theme (`themes/<name>.toml`) |
| `apps.zathura { theme, opacity ? 1.0 }` | zathurarc color options |
| `apps.mpv theme` | mpv options for the on-screen display |
| `apps.yazi theme` | yazi `theme.toml` colors |
| `apps.niri theme` | niri `layout` colors |
| `apps.foot theme` | foot.ini `colors-dark` or `colors-light` (by the theme's variant) and `main.initial-color-theme` |
| `apps.alacritty theme` | alacritty.toml `colors` |
| `apps.ghostty theme` | ghostty config colors and `palette` |
| `apps.wezterm theme` | A wezterm `colors` table, including the tab bar |
| `apps.hyprland theme` | Hyprland (0.55+, Lua) border, group, groupbar, shadow and background colors, for `hl.config()` |
| `apps.hyprlock theme` | `variables` (`$base00`–`$base17`, as `rgb()`) and `widgets` (a themed background and input field) |
| `apps.swaylock theme` | swaylock config colors for each indicator state |
| `apps.waybar theme` | A stylesheet: `@define-color` for every color and a few named ones, then a base style for the bar |
| `apps.fuzzel theme` | fuzzel.ini `colors` (RRGGBBAA) |
| `apps.mako theme` | mako config colors, with a border for each urgency |
| `apps.btop theme` | A btop theme, as `theme[key]` names |
| `apps.tmux theme` | tmux options (`set -g`) for the status line, windows, panes, messages and copy mode |
| `apps.freecad theme` | FreeCAD 1.1+ preferences for freecad-flake's `userCfg` (see [CAD apps](#cad-apps)) |
| `apps.constructcraft theme` | ConstructCraft's color tokens for constructcraft-flake's `palette` (see [CAD apps](#cad-apps)) |
| `apps.gtk theme` | libadwaita's colors: `colors`, plus `css.gtk4` (CSS variables) and `css.gtk3` (`@define-color`, for adw-gtk3) |
| `apps.qtct theme` | A qt5ct/qt6ct color scheme for `lib.generators.toINI` |

Programs that use the terminal's 16 colors, such as bat's `base16` theme, follow
kitty's palette.

### With nix-wrapper-modules

`wrapperModules.<app>` (alacritty, bat, btop, eza, fish, foot, fuzzel, ghostty,
git, helix, hyprland, hyprlock, imv, kitty, mako, mpv, niri, ripgrep, starship,
swaylock, tmux, wezterm, yazi and zathura) sets those colors on the matching
[nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules)
wrapper. Import it and pick a theme:

```nix
inputs.nix-wrapper-modules.wrappers.kitty.wrap {
  inherit pkgs;
  imports = [ inputs.twinight.wrapperModules.kitty ];
  base24.theme = "birdland"; # or an attrset of base00–base17
  base24.opacity = 0.95;     # the terminals and zathura
}
```

The helix module adds the theme as `base24` and selects it (`settings.theme`, at
default priority, so you can pick another). It has a `transparent` option that
leaves the background to the terminal. This flake doesn't depend on
nix-wrapper-modules: the modules only set the wrappers' own options.

The hyprland module puts an `hl.config()` call at the start of `configFile`, so
your own config can change any of its colors; give the rest of your config as
lines there, since a path can't be merged with it. The hyprlock module always
sets the `$base00`–`$base17` variables and adds its background and input field
unless `base24.widgets = false`. The btop module adds the theme as `base24` and
selects it at default priority. The tmux module puts its `set -g` lines at the
start of `configBefore`. There's no waybar module: nix-wrapper-modules' waybar
wrapper doesn't pass its `style.css` to waybar yet, so put `apps.waybar theme`
in your own stylesheet.

Without flakes, import them from `wrappers/` the way you import `lib/`:

```nix
let
  base24 = import "${twinight}/lib" { inherit (pkgs) lib; };
  wrappers = import "${twinight}/wrappers" { inherit (pkgs) lib; inherit base24; };
in
wrappers.kitty
```

## CAD apps

FreeCAD and ConstructCraft aren't wrapped by nix-wrapper-modules; their own
flakes take the colors.

**FreeCAD** (1.1 or later): `apps.freecad theme` is a parameter tree in
[freecad-flake](https://github.com/chrisppy/freecad-flake)'s `userCfg` format.
It picks FreeCAD's built-in Dark or Light theme by the theme's variant and
replaces its stylesheet colors through `Themes/UserParameters`, then colors the
3D view, selection, the sketcher, the navigation cube, the Python console and
editor, the report view, and Draft, Measure, PartDesign, Spreadsheet and
TechDraw. Use `cfgMode = "merge"`, so the colors are set at every launch and the
rest of your preferences stay FreeCAD's:

```nix
programs.freecad = {
  userCfg = inputs.twinight.lib.base24.apps.freecad config.lib.base24.selected;
  cfgMode = "merge";
};
```

`userCfg` merges across modules, so your own `userCfg` settings can sit in
another module. TechDraw pages stay white, since drawings print.

**ConstructCraft** builds its palettes in, with no theme file to read, so
[constructcraft-flake](https://github.com/chrisppy/constructcraft-flake)'s
package takes a `palette` override that replaces its dark palette (or its light
one, for a light theme) at build time. Pick that one in ConstructCraft's
preferences. The paper under drawings and the matte around renders keep
ConstructCraft's colors.

```nix
inputs.constructcraft-flake.packages.${pkgs.system}.default.override {
  palette = inputs.twinight.lib.base24.apps.constructcraft config.lib.base24.selected;
}
```

## GTK and Qt apps

GTK and Qt colors are settings for every app built on them, not for one program,
so they come as a NixOS module instead of a wrapper: `nixosModules.toolkits`. It
imports `nixosModules.default`, so it uses the same `base24.theme`.

```nix
{ inputs, ... }: {
  imports = [ inputs.twinight.nixosModules.toolkits ];

  base24 = {
    theme = "birdland";
    gtk.enable = true;
    qt.enable = true;
  };
}
```

| Option | Default | Colors |
| ------------------- | ------- | -------------------------------------- |
| `base24.gtk.enable` | `false` | GTK 3, GTK 4 and libadwaita apps |
| `base24.qt.enable` | `false` | Qt 5 and Qt 6 apps (with Fusion style) |

They also take the other things set in the same files, all optional. Each is
`{ name; package ? null; }` (plus `size` for fonts and cursors), and a package
given is installed:

| Option | Default size | Used by |
| ------------------------------- | ------------ | -------------------------------------- |
| `base24.toolkits.iconTheme` | | GTK and Qt |
| `base24.toolkits.font` | 11 | GTK and Qt (Qt's `general` font) |
| `base24.toolkits.monospaceFont` | 11 | GTK (dconf) and Qt (Qt's `fixed` font) |
| `base24.toolkits.cursorTheme` | 24 | GTK |

What they set:

- **GTK 3 and plain GTK 4**: a theme named `base24`, which is
  [adw-gtk3](https://github.com/lassekongo83/adw-gtk3) in the theme's variant
  with the colors added. It is selected in `/etc/xdg/gtk-3.0/settings.ini` and
  `/etc/xdg/gtk-4.0/settings.ini`, and in the system dconf database
  (`org.gnome.desktop.interface`: `gtk-theme`, and `color-scheme` from the
  theme's variant), which GTK reads instead on Wayland.
- **libadwaita**: it ignores themes, so each user's `~/.config/gtk-4.0/gtk.css`
  links to the colors as CSS variables.
- **Qt**: `qt.platformTheme = "qt5ct"`, which qt6ct also answers to, and each
  user's `qt5ct/qt5ct.conf` and `qt6ct/qt6ct.conf` link to a config that uses
  Fusion and the theme's palette.

The links in your home directory are made by systemd-tmpfiles when you log in.
They point at `/etc/xdg/base24`, so a theme change takes effect without
replacing them; restart an app to see it. A file that is already there is left
alone, so remove your own `gtk-4.0/gtk.css`, `qt5ct.conf` or `qt6ct.conf` (or
one left by Home Manager or Stylix) to let the link be made. Likewise, your own
dconf settings win over the system database; to clear old ones:

```sh
dconf reset /org/gnome/desktop/interface/gtk-theme
dconf reset /org/gnome/desktop/interface/color-scheme
```

Because the Qt configs are links to a read-only file, qt5ct and qt6ct can show
your settings but not save them.
