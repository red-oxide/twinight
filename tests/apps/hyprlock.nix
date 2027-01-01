# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ base24, theme, ... }:

let
  hyprlock = base24.apps.hyprlock theme;
  rgb = name: "rgb(${base24.getColor theme name})";
in
{
  variables =
    hyprlock.variables."$base00" == rgb "base00"
    && hyprlock.variables."$base17" == rgb "base17"
    && builtins.length (builtins.attrNames hyprlock.variables) == 24;
  widgets =
    (builtins.head hyprlock.widgets.background).color == rgb "base00"
    && (builtins.head hyprlock.widgets.input-field).fail_color == rgb "base08";
}
