# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# A stylesheet for Waybar: every color as `@define-color base00 #rrggbb;`
# and a few named ones (background, foreground, accent, warning, critical),
# for your own style.css to use, plus a base style for the bar.
{ lib, hex, ... }:

theme:
let
  c = hex theme;
  named = {
    background = c.base00;
    background-alt = c.base01;
    foreground = c.base05;
    muted = c.base04;
    accent = c.base0D;
    warning = c.base0A;
    critical = c.base08;
  };
in
lib.concatStrings (
  lib.mapAttrsToList (name: value: "@define-color ${name} ${value};\n") (c // named)
)
+ ''

  window#waybar {
    background-color: @background;
    color: @foreground;
  }

  #workspaces button.focused,
  #workspaces button.active {
    color: @background;
    background-color: @accent;
  }

  #workspaces button.urgent,
  .warning {
    color: @warning;
  }

  .critical {
    color: @critical;
  }

  tooltip {
    background-color: @background-alt;
    color: @foreground;
  }
''
