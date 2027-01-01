# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Twinight Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Twinight: the first game, before the lights come
  # on. Accents are deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "f4f0e6"; # Evening sky — primary background
  base01 = "ebe6da"; # Pale dusk — panels / secondary background
  base02 = "dcd5c5"; # Haze — selection / highlighted background
  base03 = "9c968a"; # Dugout gray — comments / inactive elements
  base04 = "625d55"; # Shadow — muted foreground
  base05 = "1d1f2c"; # Night indigo — primary foreground
  base06 = "151722"; # Night indigo — bright foreground
  base07 = "0d0e16"; # Night indigo — maximum contrast
  base08 = "b24000"; # Deep bird orange — variables / errors
  base09 = "8b5c00"; # Deep sodium amber — numbers / constants
  base0A = "806200"; # Deep light-tower gold — classes / warnings
  base0B = "28743b"; # Deep outfield green — strings / success
  base0C = "14716f"; # Deep twilight teal — support / escapes
  base0D = "43669f"; # Deep dusk blue — functions / links
  base0E = "79569f"; # Deep afterglow violet — keywords
  base0F = "925730"; # Deep infield clay — deprecated / embedded

  # Base24 extensions
  base10 = "f0ece2"; # Pale dusk — darker background
  base11 = "ede9df"; # Pale dusk — darkest background
  base12 = "9b3700"; # Intense bird orange — bright red
  base13 = "6f5400"; # Intense light-tower gold — bright yellow
  base14 = "15652d"; # Intense outfield green — bright green
  base15 = "006260"; # Intense twilight teal — bright cyan
  base16 = "35588f"; # Intense dusk blue — bright blue
  base17 = "6b488f"; # Intense afterglow violet — bright magenta
}
