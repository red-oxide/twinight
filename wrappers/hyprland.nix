# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# An hl.config() call at the start of the Lua config, so your own config,
# after it, can still change any of these colors. Give the rest of your
# config as inline lines in configFile: a path there can't be merged.
{ lib, base24, ... }:

{
  apply = theme: _: {
    configFile = lib.mkBefore ''
      hl.config(${lib.generators.toLua { } (base24.apps.hyprland theme)})
    '';
  };
}
