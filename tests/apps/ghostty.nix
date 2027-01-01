# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  ghostty = base24.apps.ghostty theme;
in
{
  palette =
    builtins.length ghostty.palette == 16
    && builtins.elemAt ghostty.palette 1 == "1=${hex "base08"}"
    && builtins.elemAt ghostty.palette 9 == "9=${hex "base12"}";
  colors = ghostty.background == hex "base00" && ghostty.selection-background == hex "base02";
}
