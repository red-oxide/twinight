# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ base24, theme, ... }:

let
  colors = (base24.apps.fuzzel theme).colors;
in
{
  # RRGGBBAA, opaque.
  colors =
    colors.background == "${base24.getColor theme "base00"}ff"
    && colors.match == "${base24.getColor theme "base0A"}ff";
}
