# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# swaylock config: the background and the indicator in each state (typing,
# verifying, cleared, wrong, Caps Lock). swaylock wants hex with no "#".
{ core, ... }:

theme:
let
  c = core.getColors theme;
  state = suffix: inside: ring: text: {
    "inside${suffix}-color" = c.${inside};
    "ring${suffix}-color" = c.${ring};
    "text${suffix}-color" = c.${text};
  };
in
{
  color = c.base00;
  line-color = c.base00;
  separator-color = c.base00;
  key-hl-color = c.base0B;
  bs-hl-color = c.base08;
  caps-lock-key-hl-color = c.base0B;
  caps-lock-bs-hl-color = c.base08;
  layout-bg-color = c.base01;
  layout-border-color = c.base02;
  layout-text-color = c.base05;
}
// state "" "base01" "base0D" "base05"
// state "-clear" "base01" "base0A" "base0A"
// state "-ver" "base01" "base16" "base16"
// state "-wrong" "base01" "base08" "base08"
// state "-caps-lock" "base01" "base09" "base09"
