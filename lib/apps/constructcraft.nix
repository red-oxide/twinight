# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# ConstructCraft's color tokens (crates/cc_app/src/theme.rs `Palette`), as
# "#rrggbb", plus `dark` from the theme's variant. ConstructCraft builds its
# palettes in, so these go to constructcraft-flake's `palette` override,
# which replaces its dark or light palette at build time. paper, matte and
# matte_text stay ConstructCraft's own: drawings sit on white paper and
# renders on a neutral dark matte in both themes.
{ lib, core, ... }:

theme:
let
  c = core.getColors theme;
  hex = name: "#${c.${name}}";

  # `amount` (0–1) of color a over color b, for the soft accent fill.
  mix =
    amount: a: b:
    let
      channel = name: i: lib.fromHexString (builtins.substring i 2 c.${name});
      blend =
        i:
        let
          v = builtins.floor (amount * channel a i + (1 - amount) * channel b i + 0.5);
          h = lib.toLower (lib.toHexString v);
        in
        if builtins.stringLength h == 1 then "0${h}" else h;
    in
    "#${blend 0}${blend 2}${blend 4}";
in
{
  app_bg = hex "base10";
  panel = hex "base01";
  surface = hex "base02";
  canvas = hex "base00";
  sheet_bg = hex "base02";
  border = hex "base02";
  border_strong = hex "base03";
  text = hex "base05";
  text_muted = hex "base04";
  text_faint = hex "base03";
  accent = hex "base0D";
  accent_soft = mix 0.25 "base0D" "base00";
  accent_text = hex "base16";
  hover = hex "base02";
  pressed = hex "base03";
  danger = hex "base08";
  warning = hex "base0A";
  success = hex "base0B";
  temporary = hex "base0C";
  icon_ink = hex "base05";
  icon_tint = hex "base16";
  syntax_command = hex "base0E";
  dark = (core.getMeta theme).variant == "dark";
}
