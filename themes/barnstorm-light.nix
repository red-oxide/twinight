# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Barnstorm Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Barnstorm: an old newspaper box score. Accents
  # are deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "f3ead6"; # Aged paper — primary background
  base01 = "ebe0c8"; # Aged paper — panels / secondary background
  base02 = "ddd0b4"; # Newsprint — selection / highlighted background
  base03 = "a3977f"; # Faded ink — comments / inactive elements
  base04 = "6a5f4c"; # Tobacco — muted foreground
  base05 = "2a241b"; # Old leather — primary foreground
  base06 = "1f1a14"; # Old leather — bright foreground
  base07 = "15120d"; # Old leather — maximum contrast
  base08 = "a84132"; # Deep barn red — variables / errors
  base09 = "965111"; # Deep pumpkin — numbers / constants
  base0A = "7b5e00"; # Deep mustard — classes / warnings
  base0B = "536a34"; # Deep faded green — strings / success
  base0C = "426a61"; # Deep faded teal — support / escapes
  base0D = "506383"; # Deep flannel blue — functions / links
  base0E = "7c5771"; # Deep plum — keywords
  base0F = "7d5c3c"; # Deep leather — deprecated / embedded

  # Base24 extensions
  base10 = "efe6d2"; # Aged paper — darker background
  base11 = "ece3cf"; # Aged paper — darkest background
  base12 = "973124"; # Intense barn red — bright red
  base13 = "6a5100"; # Intense mustard — bright yellow
  base14 = "455c26"; # Intense faded green — bright green
  base15 = "345c53"; # Intense faded teal — bright cyan
  base16 = "425574"; # Intense flannel blue — bright blue
  base17 = "6d4963"; # Intense plum — bright magenta
}
