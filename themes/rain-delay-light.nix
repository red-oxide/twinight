# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Rain Delay Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Rain Delay: an overcast afternoon. Accents are
  # deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "eef1f3"; # Overcast — primary background
  base01 = "e5e9ec"; # Overcast — panels / secondary background
  base02 = "d5dbe0"; # Cloud — selection / highlighted background
  base03 = "98a1aa"; # Rain gray — comments / inactive elements
  base04 = "5c6670"; # Storm gray — muted foreground
  base05 = "1f262d"; # Wet slate — primary foreground
  base06 = "171c22"; # Wet slate — bright foreground
  base07 = "0f1317"; # Wet slate — maximum contrast
  base08 = "985450"; # Deep brick dust — variables / errors
  base09 = "8c5c38"; # Deep wet clay — numbers / constants
  base0A = "7f6400"; # Deep warning-flag yellow — classes / warnings
  base0B = "4f6f4b"; # Deep outfield grass — strings / success
  base0C = "466e6e"; # Deep puddle — support / escapes
  base0D = "526985"; # Deep tarp blue — functions / links
  base0E = "755f84"; # Deep storm violet — keywords
  base0F = "716554"; # Deep wet canvas — deprecated / embedded

  # Base24 extensions
  base10 = "eaedef"; # Overcast — darker background
  base11 = "e7eaec"; # Overcast — darkest background
  base12 = "884642"; # Intense brick dust — bright red
  base13 = "6e5600"; # Intense warning-flag yellow — bright yellow
  base14 = "41613d"; # Intense outfield grass — bright green
  base15 = "386060"; # Intense puddle — bright cyan
  base16 = "445b76"; # Intense tarp blue — bright blue
  base17 = "675175"; # Intense storm violet — bright magenta
}
