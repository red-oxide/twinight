# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  btop = base24.apps.btop theme;
in
{
  colors = btop.main_bg == hex "base00" && btop.hi_fg == hex "base0D";
  # Meters run from an accent to its bright.
  ramps =
    btop.used_start == hex "base09" && btop.used_end == hex "base12" && btop.cpu_end == hex "base08";
}
