# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Cactus Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Cactus: the desert at noon. Accents are
  # deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "f6efe3"; # Sun-bleached sand — primary background
  base01 = "eee5d6"; # Sand — panels / secondary background
  base02 = "e0d4c0"; # Dune — selection / highlighted background
  base03 = "a6998a"; # Dust — comments / inactive elements
  base04 = "6b5d50"; # Mesa brown — muted foreground
  base05 = "2a201a"; # Desert night — primary foreground
  base06 = "1f1813"; # Desert night — bright foreground
  base07 = "140f0c"; # Desert night — maximum contrast
  base08 = "b33d2a"; # Deep chili red — variables / errors
  base09 = "a04e23"; # Deep terracotta — numbers / constants
  base0A = "816000"; # Deep desert gold — classes / warnings
  base0B = "45702f"; # Deep saguaro green — strings / success
  base0C = "4c6d55"; # Deep sage — support / escapes
  base0D = "3e6a8d"; # Deep desert sky — functions / links
  base0E = "a24769"; # Deep prickly-pear pink — keywords
  base0F = "815f3f"; # Deep adobe — deprecated / embedded

  # Base24 extensions
  base10 = "f2ebdf"; # Sand — darker background
  base11 = "efe8dc"; # Sand — darkest background
  base12 = "a22c1a"; # Intense chili red — bright red
  base13 = "705300"; # Intense desert gold — bright yellow
  base14 = "376120"; # Intense saguaro green — bright green
  base15 = "3e5f47"; # Intense sage — bright cyan
  base16 = "305c7e"; # Intense desert sky — bright blue
  base17 = "92385b"; # Intense prickly-pear pink — bright magenta
}
