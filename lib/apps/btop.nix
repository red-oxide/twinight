# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# A btop theme: each `theme[key]` as an attrset key. The meters run from a
# normal accent to its base24 bright.
{ hex, ... }:

theme:
let
  c = hex theme;
  ramp = name: start: mid: end: {
    "${name}_start" = c.${start};
    "${name}_mid" = c.${mid};
    "${name}_end" = c.${end};
  };
in
{
  main_bg = c.base00;
  main_fg = c.base05;
  title = c.base05;
  hi_fg = c.base0D;
  selected_bg = c.base02;
  selected_fg = c.base07;
  inactive_fg = c.base03;
  graph_text = c.base04;
  meter_bg = c.base02;
  proc_misc = c.base0C;
  cpu_box = c.base0D;
  mem_box = c.base0B;
  net_box = c.base0E;
  proc_box = c.base09;
  div_line = c.base02;
}
// ramp "temp" "base0B" "base0A" "base08"
// ramp "cpu" "base0B" "base0A" "base08"
// ramp "free" "base0C" "base15" "base15"
// ramp "cached" "base0D" "base16" "base16"
// ramp "available" "base0A" "base13" "base13"
// ramp "used" "base09" "base08" "base12"
// ramp "download" "base0D" "base16" "base15"
// ramp "upload" "base0E" "base17" "base12"
// ramp "process" "base0B" "base0C" "base0D"
