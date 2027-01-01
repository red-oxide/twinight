# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  lib,
  base24,
  theme,
  hex,
  ...
}:

let
  palette = base24.apps.constructcraft theme;
in
{
  tokens =
    palette.canvas == hex "base00" && palette.accent == hex "base0D" && palette.text == hex "base05";
  variant = palette.dark == ((base24.getMeta theme).variant == "dark");
  # accent_soft sits between the background and the accent.
  soft = lib.hasPrefix "#" palette.accent_soft && builtins.stringLength palette.accent_soft == 7;
  # ConstructCraft keeps its own paper and matte.
  untouched = !(palette ? paper) && !(palette ? matte);
}
