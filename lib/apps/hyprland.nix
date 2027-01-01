# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Hyprland options for `hl.config` (its Lua config, Hyprland 0.55 and later):
# window borders (the active one a gradient), shadows, group borders and the
# group bar, and the background and splash text.
{ hex, ... }:

theme:
let
  c = hex theme;
in
{
  general.col = {
    active_border = {
      colors = [
        c.base0D
        c.base16
      ];
      angle = 45;
    };
    inactive_border = c.base03;
    nogroup_border = c.base02;
    nogroup_border_active = c.base0E;
  };
  decoration.shadow = {
    color = "${c.base11}ee";
    color_inactive = "${c.base11}99";
  };
  group = {
    col = {
      border_active = c.base16;
      border_inactive = c.base03;
      border_locked_active = c.base13;
      border_locked_inactive = c.base02;
    };
    groupbar = {
      text_color = c.base00;
      text_color_inactive = c.base05;
      text_color_locked_active = c.base00;
      text_color_locked_inactive = c.base05;
      col = {
        active = c.base0D;
        inactive = c.base02;
        locked_active = c.base0A;
        locked_inactive = c.base01;
      };
    };
  };
  misc = {
    background_color = c.base00;
    col.splash = c.base05;
  };
}
