# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# hyprlock.conf settings. hyprlock draws only the widgets a config declares,
# so this gives each color as a variable ($base00 to $base17, as rgb(...))
# for your own widgets, plus a themed background and input field:
#
#   variables  { "$base00" = "rgb(...)"; ... }
#   widgets    { background = [ ... ]; input-field = [ ... ]; }
{ lib, core, ... }:

theme:
let
  c = core.getColors theme;
  rgb = name: "rgb(${c.${name}})";
in
{
  variables = lib.mapAttrs' (name: _: lib.nameValuePair "\$${name}" (rgb name)) c;
  widgets = {
    background = [ { color = rgb "base00"; } ];
    input-field = [
      {
        outer_color = rgb "base0D";
        inner_color = rgb "base01";
        font_color = rgb "base05";
        placeholder_color = rgb "base04";
        check_color = rgb "base0A";
        fail_color = rgb "base08";
        capslock_color = rgb "base09";
        numlock_color = rgb "base0C";
        bothlock_color = rgb "base0E";
      }
    ];
  };
}
