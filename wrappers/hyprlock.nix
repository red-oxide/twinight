# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Always the $base00–$base17 variables, for your own widgets; and, unless
# `base24.widgets = false`, a themed background and input field.
{ lib, base24, ... }:

let
  apps = base24.apps.hyprlock;
in
{
  extraOptions.widgets = lib.mkOption {
    type = lib.types.bool;
    default = true;
    description = "Add a themed background and input field (turn off to style your own widgets with the variables).";
  };
  apply = theme: cfg: {
    settings = (apps theme).variables // lib.optionalAttrs cfg.widgets (apps theme).widgets;
  };
}
