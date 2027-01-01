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
  css = base24.apps.waybar theme;
in
{
  defines =
    lib.hasInfix "@define-color base08 ${hex "base08"};" css
    && lib.hasInfix "@define-color accent ${hex "base0D"};" css
    && lib.hasInfix "@define-color base17 " css;
  style = lib.hasInfix "window#waybar" css;
}
