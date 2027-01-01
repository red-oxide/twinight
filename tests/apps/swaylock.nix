# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ base24, theme, ... }:

let
  swaylock = base24.apps.swaylock theme;
  bare = name: base24.getColor theme name;
in
{
  colors =
    swaylock.color == bare "base00"
    && swaylock.ring-color == bare "base0D"
    && swaylock.ring-wrong-color == bare "base08"
    && swaylock.inside-ver-color == bare "base01";
}
