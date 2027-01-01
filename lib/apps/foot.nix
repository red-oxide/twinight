# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# foot.ini: the 16 ANSI colors, with base24's brights, and the cursor,
# selection, URL, search and jump-label colors. They go in `colors-dark` or
# `colors-light`, by the theme's variant, and `initial-color-theme` picks it.
# foot wants six hex digits with no "#".
{ core, ansi, ... }:

theme:
let
  c = core.getColors theme;
  variant = (core.getMeta theme).variant;
  pair = fg: bg: "${c.${fg}} ${c.${bg}}";
  palette = builtins.listToAttrs (
    builtins.genList (i: {
      name = if i < 8 then "regular${toString i}" else "bright${toString (i - 8)}";
      value = c.${builtins.elemAt ansi i};
    }) 16
  );
in
{
  main.initial-color-theme = variant;
  "colors-${variant}" = palette // {
    background = c.base00;
    foreground = c.base05;
    cursor = pair "base00" "base05";
    selection-foreground = c.base05;
    selection-background = c.base02;
    urls = c.base0D;
    jump-labels = pair "base00" "base0A";
    scrollback-indicator = pair "base00" "base0D";
    search-box-no-match = pair "base00" "base08";
    search-box-match = pair "base00" "base0A";
    flash = c.base0A;
  };
}
