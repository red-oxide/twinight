# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# WezTerm `colors`: the ANSI and bright colors, with base24's brights, the
# cursor, selection and split, and the tab bar.
{ hex, ansi, ... }:

theme:
let
  c = hex theme;
  slice = offset: builtins.genList (i: c.${builtins.elemAt ansi (offset + i)}) 8;
  tab = bg: fg: {
    bg_color = c.${bg};
    fg_color = c.${fg};
  };
in
{
  foreground = c.base05;
  background = c.base00;
  cursor_bg = c.base05;
  cursor_fg = c.base00;
  cursor_border = c.base05;
  selection_fg = c.base05;
  selection_bg = c.base02;
  scrollbar_thumb = c.base02;
  split = c.base03;
  ansi = slice 0;
  brights = slice 8;
  tab_bar = {
    background = c.base11;
    active_tab = tab "base0D" "base00";
    inactive_tab = tab "base10" "base04";
    inactive_tab_hover = tab "base02" "base05";
    new_tab = tab "base10" "base04";
    new_tab_hover = tab "base02" "base05";
  };
}
