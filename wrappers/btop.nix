# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Adds the colors as a btop theme named `base24` and selects it, at default
# priority so another can still be picked.
{ lib, base24, ... }:

{
  apply = theme: _: {
    themes.base24 = lib.concatStrings (
      lib.mapAttrsToList (key: value: "theme[${key}]=\"${value}\"\n") (base24.apps.btop theme)
    );
    settings.color_theme = lib.mkDefault "base24";
  };
}
