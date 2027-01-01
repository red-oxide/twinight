# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# fuzzel.ini `colors`, as fuzzel wants them: eight hex digits, RRGGBBAA.
{ core, ... }:

theme:
let
  c = core.getColors theme;
  opaque = name: "${c.${name}}ff";
in
{
  colors = {
    background = opaque "base00";
    text = opaque "base05";
    prompt = opaque "base0D";
    placeholder = opaque "base03";
    input = opaque "base05";
    match = opaque "base0A";
    selection = opaque "base02";
    selection-text = opaque "base07";
    selection-match = opaque "base13";
    counter = opaque "base04";
    border = opaque "base0D";
  };
}
