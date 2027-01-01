# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Twinight";
  author = "chrisppy";
  variant = "dark";
  # twinight's own theme: a doubleheader's second game, under the lights at
  # dusk. Night indigo, sodium-lamp amber, infield clay and outfield green,
  # with the bird orange of twinight's icon.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "131522"; # Night indigo — primary background
  base01 = "1a1d2d"; # Night indigo — panels / secondary background
  base02 = "2a2e44"; # Dusk slate — selection / highlighted background
  base03 = "4e5474"; # Dugout shadow — comments / inactive elements
  base04 = "8b90ab"; # Haze — muted foreground
  base05 = "e6e1d3"; # Lamp-lit cream — primary foreground
  base06 = "f1ede2"; # Warm white — bright foreground
  base07 = "fbf8f0"; # White — maximum contrast
  base08 = "e8590c"; # Bird orange — variables / errors
  base09 = "f0a830"; # Sodium amber — numbers / constants
  base0A = "e9c46a"; # Light-tower gold — classes / warnings
  base0B = "5fae6e"; # Outfield green — strings / success
  base0C = "6cc3c0"; # Twilight teal — support / escapes
  base0D = "7aa2e3"; # Dusk blue — functions / links
  base0E = "b48ee0"; # Afterglow violet — keywords
  base0F = "c7845a"; # Infield clay — deprecated / embedded

  # Base24 extensions
  base10 = "0e0f1c"; # Night indigo — darker background
  base11 = "090b17"; # Night indigo — darkest background
  base12 = "ff7941"; # Bright bird orange — bright red
  base13 = "ffdf94"; # Bright light-tower gold — bright yellow
  base14 = "78c886"; # Bright outfield green — bright green
  base15 = "86ddda"; # Bright twilight teal — bright cyan
  base16 = "92bbfe"; # Bright dusk blue — bright blue
  base17 = "cda7fb"; # Bright afterglow violet — bright magenta
}
