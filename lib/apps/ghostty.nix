# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Ghostty config: the 16-color palette, with base24's brights, and the
# background, cursor, selection and split divider.
{ hex, ansi, ... }:

theme:
let
  c = hex theme;
in
{
  background = c.base00;
  foreground = c.base05;
  cursor-color = c.base05;
  cursor-text = c.base00;
  selection-background = c.base02;
  selection-foreground = c.base05;
  split-divider-color = c.base02;
  # One `palette = N=#rrggbb` line each.
  palette = builtins.genList (i: "${toString i}=${c.${builtins.elemAt ansi i}}") 16;
}
