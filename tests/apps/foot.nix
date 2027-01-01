# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  lib,
  base24,
  theme,
  ...
}:

let
  bare = name: base24.getColor theme name;
  dark = base24.apps.foot theme;
  light = base24.apps.foot (theme // { variant = "light"; });
in
{
  # No "#", and the section follows the variant.
  palette =
    dark."colors-dark".background == bare "base00"
    && dark."colors-dark".regular1 == bare "base08"
    && dark."colors-dark".bright1 == bare "base12"
    && dark."colors-dark".cursor == "${bare "base00"} ${bare "base05"}";
  variant =
    dark.main.initial-color-theme == "dark"
    && light.main.initial-color-theme == "light"
    && light ? "colors-light"
    && !(light ? "colors-dark");
  noHash = !(lib.hasInfix "#" (builtins.toJSON dark));
}
