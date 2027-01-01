# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# mako config: notification colors, and a border for each urgency.
{ hex, ... }:

theme:
let
  c = hex theme;
in
{
  background-color = c.base01;
  text-color = c.base05;
  border-color = c.base0D;
  progress-color = "over ${c.base02}";
  "urgency=low".border-color = c.base03;
  "urgency=high" = {
    border-color = c.base08;
    text-color = c.base07;
  };
}
