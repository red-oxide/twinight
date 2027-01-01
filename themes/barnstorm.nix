# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Barnstorm";
  author = "chrisppy";
  variant = "dark";
  # The barnstorming tours of old: sepia photographs, faded flannel
  # uniforms, barn red and scuffed leather.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "1c1914"; # Old leather — primary background
  base01 = "24201a"; # Old leather — panels / secondary background
  base02 = "383127"; # Dugout wood — selection / highlighted background
  base03 = "5c5244"; # Tobacco — comments / inactive elements
  base04 = "a29887"; # Faded flannel — muted foreground
  base05 = "e8dcc4"; # Sepia cream — primary foreground
  base06 = "f1e8d6"; # Sepia cream — bright foreground
  base07 = "faf5ea"; # White — maximum contrast
  base08 = "d86755"; # Barn red — variables / errors
  base09 = "d88a4e"; # Pumpkin — numbers / constants
  base0A = "d4b053"; # Mustard — classes / warnings
  base0B = "8faa6e"; # Faded green — strings / success
  base0C = "86b3a8"; # Faded teal — support / escapes
  base0D = "8ea4c9"; # Flannel blue — functions / links
  base0E = "b48aa8"; # Plum — keywords
  base0F = "b99470"; # Leather — deprecated / embedded

  # Base24 extensions
  base10 = "16130e"; # Old leather — darker background
  base11 = "120f0a"; # Old leather — darkest background
  base12 = "f4806d"; # Bright barn red — bright red
  base13 = "eeca6d"; # Bright mustard — bright yellow
  base14 = "a8c386"; # Bright faded green — bright green
  base15 = "9fcdc1"; # Bright faded teal — bright cyan
  base16 = "a7bde3"; # Bright flannel blue — bright blue
  base17 = "cea3c1"; # Bright plum — bright magenta
}
