# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  wezterm = base24.apps.wezterm theme;
in
{
  palette =
    builtins.elemAt wezterm.ansi 1 == hex "base08"
    && builtins.elemAt wezterm.brights 1 == hex "base12"
    && builtins.length wezterm.brights == 8;
  tabBar =
    wezterm.tab_bar.background == hex "base11" && wezterm.tab_bar.active_tab.bg_color == hex "base0D";
}
