# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Blue Ridge";
  author = "chrisppy";
  variant = "dark";
  # The Appalachian ridges: blue haze on the far ridgelines, fall orange,
  # rhododendron pink, moss and the cardinal.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "151b24"; # Ridge night — primary background
  base01 = "1c232e"; # Ridge night — panels / secondary background
  base02 = "2c3542"; # Far ridge — selection / highlighted background
  base03 = "4f5b6b"; # Slate — comments / inactive elements
  base04 = "8d99a8"; # Mist — muted foreground
  base05 = "dfe6ea"; # Morning mist — primary foreground
  base06 = "eaf0f3"; # Morning mist — bright foreground
  base07 = "f7fafb"; # White — maximum contrast
  base08 = "e1635b"; # Cardinal red — variables / errors
  base09 = "e98f4a"; # Autumn orange — numbers / constants
  base0A = "e3c05c"; # Goldenrod — classes / warnings
  base0B = "8dba6c"; # Moss — strings / success
  base0C = "6fc0b6"; # Creek teal — support / escapes
  base0D = "84aee0"; # Ridge haze — functions / links
  base0E = "d88ac2"; # Rhododendron — keywords
  base0F = "b89a7c"; # Bark — deprecated / embedded

  # Base24 extensions
  base10 = "0f151e"; # Ridge night — darker background
  base11 = "0b1119"; # Ridge night — darkest background
  base12 = "fd7c73"; # Bright cardinal red — bright red
  base13 = "feda77"; # Bright goldenrod — bright yellow
  base14 = "a6d485"; # Bright moss — bright green
  base15 = "89dad0"; # Bright creek teal — bright cyan
  base16 = "9dc8fb"; # Bright ridge haze — bright blue
  base17 = "f3a3dc"; # Bright rhododendron — bright magenta
}
