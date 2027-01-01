# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Sets `colors` in the wrapper's luaInfo, which is the config unless you
# write your own wezterm.lua (then read them with require('nix-info')).
{
  lib,
  base24,
  opacity,
  ...
}:

{
  extraOptions = { inherit opacity; };
  apply = theme: cfg: {
    luaInfo = lib.mkMerge [
      { colors = base24.apps.wezterm theme; }
      (lib.mkIf (cfg.opacity != 1.0) { window_background_opacity = cfg.opacity; })
    ];
  };
}
