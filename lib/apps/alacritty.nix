# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# alacritty.toml `colors`: the 16 ANSI colors, with base24's brights, and the
# cursor, selection, search, hints and footer bar.
{ hex, ansi, ... }:

theme:
let
  c = hex theme;
  color = i: c.${builtins.elemAt ansi i};
  names = [
    "black"
    "red"
    "green"
    "yellow"
    "blue"
    "magenta"
    "cyan"
    "white"
  ];
  row =
    offset:
    builtins.listToAttrs (
      builtins.genList (i: {
        name = builtins.elemAt names i;
        value = color (offset + i);
      }) 8
    );
in
{
  colors = {
    primary = {
      background = c.base00;
      foreground = c.base05;
      dim_foreground = c.base04;
      bright_foreground = c.base07;
    };
    cursor = {
      text = c.base00;
      cursor = c.base05;
    };
    vi_mode_cursor = {
      text = c.base00;
      cursor = c.base16;
    };
    selection = {
      text = c.base05;
      background = c.base02;
    };
    search = {
      matches = {
        foreground = c.base00;
        background = c.base0A;
      };
      focused_match = {
        foreground = c.base00;
        background = c.base13;
      };
    };
    hints = {
      start = {
        foreground = c.base00;
        background = c.base0D;
      };
      end = {
        foreground = c.base00;
        background = c.base16;
      };
    };
    footer_bar = {
      foreground = c.base04;
      background = c.base10;
    };
    normal = row 0;
    bright = row 8;
  };
}
