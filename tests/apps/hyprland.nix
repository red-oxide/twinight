# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  hyprland = base24.apps.hyprland theme;
in
{
  # The active border is a gradient, the rest plain colors.
  borders =
    hyprland.general.col.active_border.colors == [
      (hex "base0D")
      (hex "base16")
    ]
    && hyprland.general.col.inactive_border == hex "base03";
  group =
    hyprland.group.groupbar.col.active == hex "base0D"
    && hyprland.group.col.border_active == hex "base16";
  shadow = hyprland.decoration.shadow.color == "${hex "base11"}ee";
}
