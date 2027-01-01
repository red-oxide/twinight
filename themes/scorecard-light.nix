# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Scorecard Light";
  author = "chrisppy";
  variant = "light";
  # The light counterpart of Scorecard: a paper scorecard filled in with
  # pencil and red and blue ink. Accents are deepened to stay readable.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "f6f1e3"; # Scorecard paper — primary background
  base01 = "eee7d4"; # Scorecard paper — panels / secondary background
  base02 = "e0d6bd"; # Grid print — selection / highlighted background
  base03 = "a39b86"; # Faint grid — comments / inactive elements
  base04 = "6b6556"; # Pencil smudge — muted foreground
  base05 = "2b2b2b"; # Pencil graphite — primary foreground
  base06 = "1f1f1f"; # Pencil graphite — bright foreground
  base07 = "121212"; # Pencil graphite — maximum contrast
  base08 = "bc3429"; # Deep error lamp — variables / errors
  base09 = "8f5c00"; # Deep ball-count amber — numbers / constants
  base0A = "7a6400"; # Deep inning-light yellow — classes / warnings
  base0B = "507007"; # Deep hit-lamp green — strings / success
  base0C = "30706e"; # Deep chalk cyan — support / escapes
  base0D = "4267a2"; # Deep pennant blue — functions / links
  base0E = "905085"; # Deep pennant pink — keywords
  base0F = "82603c"; # Deep frame wood — deprecated / embedded

  # Base24 extensions
  base10 = "f2eddf"; # Scorecard paper — darker background
  base11 = "efeadc"; # Scorecard paper — darkest background
  base12 = "ab2119"; # Intense error lamp — bright red
  base13 = "6a5600"; # Intense inning-light yellow — bright yellow
  base14 = "446100"; # Intense hit-lamp green — bright green
  base15 = "206260"; # Intense chalk cyan — bright cyan
  base16 = "345892"; # Intense pennant blue — bright blue
  base17 = "804276"; # Intense pennant pink — bright magenta
}
