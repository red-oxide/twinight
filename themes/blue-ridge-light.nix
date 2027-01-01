# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Blue Ridge Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Blue Ridge: a hazy morning on the ridges.
  # Accents are deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "eef2f5"; # Morning haze — primary background
  base01 = "e4e9ee"; # Morning haze — panels / secondary background
  base02 = "d3dae1"; # Far ridge — selection / highlighted background
  base03 = "96a0aa"; # Slate — comments / inactive elements
  base04 = "5b6672"; # Stone — muted foreground
  base05 = "1c2430"; # Ridge night — primary foreground
  base06 = "141a23"; # Ridge night — bright foreground
  base07 = "0d1117"; # Ridge night — maximum contrast
  base08 = "b3403b"; # Deep cardinal red — variables / errors
  base09 = "a15200"; # Deep autumn orange — numbers / constants
  base0A = "7f6400"; # Deep goldenrod — classes / warnings
  base0B = "4a7129"; # Deep moss — strings / success
  base0C = "23736b"; # Deep creek teal — support / escapes
  base0D = "446995"; # Deep ridge haze — functions / links
  base0E = "944f82"; # Deep rhododendron — keywords
  base0F = "7c6247"; # Deep bark — deprecated / embedded

  # Base24 extensions
  base10 = "eaeef1"; # Morning haze — darker background
  base11 = "e7ebee"; # Morning haze — darkest background
  base12 = "a2302d"; # Intense cardinal red — bright red
  base13 = "6e5600"; # Intense goldenrod — bright yellow
  base14 = "3c6219"; # Intense moss — bright green
  base15 = "0c645d"; # Intense creek teal — bright cyan
  base16 = "365b86"; # Intense ridge haze — bright blue
  base17 = "844173"; # Intense rhododendron — bright magenta
}
