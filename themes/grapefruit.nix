# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Grapefruit";
  author = "chrisppy";
  variant = "dark";
  # Florida spring training, where the Orioles train: citrus pink and
  # orange, palm green, stucco and Gulf teal, in the shade of the palms.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "11201f"; # Palm shade — primary background
  base01 = "172927"; # Palm shade — panels / secondary background
  base02 = "253d3a"; # Mangrove — selection / highlighted background
  base03 = "46615d"; # Sea grape — comments / inactive elements
  base04 = "92aaa6"; # Spray — muted foreground
  base05 = "e8efe9"; # White sand — primary foreground
  base06 = "f2f6f2"; # White sand — bright foreground
  base07 = "fbfdfb"; # White — maximum contrast
  base08 = "f0706a"; # Grapefruit pink — variables / errors
  base09 = "f59a52"; # Citrus orange — numbers / constants
  base0A = "f0cf65"; # Lemon — classes / warnings
  base0B = "72c27d"; # Palm green — strings / success
  base0C = "4fc4bf"; # Gulf teal — support / escapes
  base0D = "73b3e8"; # Florida sky — functions / links
  base0E = "f08cc0"; # Flamingo pink — keywords
  base0F = "d7b894"; # Stucco — deprecated / embedded

  # Base24 extensions
  base10 = "0b1a19"; # Palm shade — darker background
  base11 = "071615"; # Palm shade — darkest background
  base12 = "ff938c"; # Bright grapefruit pink — bright red
  base13 = "ffe79b"; # Bright lemon — bright yellow
  base14 = "8bdc96"; # Bright palm green — bright green
  base15 = "6cded9"; # Bright gulf teal — bright cyan
  base16 = "91ccff"; # Bright florida sky — bright blue
  base17 = "ffafd7"; # Bright flamingo pink — bright magenta
}
