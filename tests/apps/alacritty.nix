# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  colors = (base24.apps.alacritty theme).colors;
in
{
  palette =
    colors.primary.background == hex "base00"
    && colors.normal.red == hex "base08"
    && colors.bright.red == hex "base12"
    && colors.bright.white == hex "base07";
  base24 =
    colors.footer_bar.background == hex "base10" && colors.vi_mode_cursor.cursor == hex "base16";
}
