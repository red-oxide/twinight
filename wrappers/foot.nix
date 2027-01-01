# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# The colors go in colors-dark or colors-light, by the theme's variant.
{
  lib,
  base24,
  opacity,
  ...
}:

{
  extraOptions = { inherit opacity; };
  apply = theme: cfg: {
    settings = lib.mkMerge [
      (base24.apps.foot theme)
      (lib.mkIf (cfg.opacity != 1.0) {
        "colors-${(base24.getMeta theme).variant}".alpha = cfg.opacity;
      })
    ];
  };
}
