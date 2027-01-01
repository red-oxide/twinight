# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Scorecard";
  author = "chrisppy";
  variant = "dark";
  # An old hand-turned scoreboard: board green with white numerals, the
  # yellow and amber lamps for the inning and the count, and a wooden frame.
  # Its light variant is the paper scorecard.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "10201a"; # Scoreboard green — primary background
  base01 = "162a22"; # Scoreboard green — panels / secondary background
  base02 = "24402f"; # Board green — selection / highlighted background
  base03 = "456452"; # Faded paint — comments / inactive elements
  base04 = "93ab9d"; # Weathered white — muted foreground
  base05 = "eef0e6"; # Numeral white — primary foreground
  base06 = "f6f7f0"; # Numeral white — bright foreground
  base07 = "ffffff"; # White — maximum contrast
  base08 = "ff6b5a"; # Error lamp — variables / errors
  base09 = "ffb347"; # Ball-count amber — numbers / constants
  base0A = "f4d35e"; # Inning-light yellow — classes / warnings
  base0B = "b5dc7a"; # Hit-lamp green — strings / success
  base0C = "8fd3d0"; # Chalk cyan — support / escapes
  base0D = "8ab4f8"; # Pennant blue — functions / links
  base0E = "e39ad5"; # Pennant pink — keywords
  base0F = "c9a27a"; # Frame wood — deprecated / embedded

  # Base24 extensions
  base10 = "0a1a14"; # Scoreboard green — darker background
  base11 = "061610"; # Scoreboard green — darkest background
  base12 = "ff9b8c"; # Bright error lamp — bright red
  base13 = "ffe796"; # Bright inning-light yellow — bright yellow
  base14 = "cff794"; # Bright hit-lamp green — bright green
  base15 = "a9edea"; # Bright chalk cyan — bright cyan
  base16 = "b0ceff"; # Bright pennant blue — bright blue
  base17 = "feb3ef"; # Bright pennant pink — bright magenta
}
