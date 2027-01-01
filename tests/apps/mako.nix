# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  mako = base24.apps.mako theme;
in
{
  colors = mako.background-color == hex "base01" && mako.border-color == hex "base0D";
  urgency =
    mako."urgency=high".border-color == hex "base08" && mako."urgency=low".border-color == hex "base03";
}
