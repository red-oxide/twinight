# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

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
      (base24.apps.ghostty theme)
      (lib.mkIf (cfg.opacity != 1.0) { background-opacity = cfg.opacity; })
    ];
  };
}
