# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  name = "Rain Delay";
  author = "chrisppy";
  variant = "dark";
  # A rain delay: the tarp on the field, wet slate and puddle silver, in
  # muted colors, with one bright warning-flag yellow.
  # Every accent from base08 to base0F reaches at least 4.5:1 contrast on base00
  # and base01.

  base00 = "1b2025"; # Wet slate — primary background
  base01 = "222830"; # Wet slate — panels / secondary background
  base02 = "323a44"; # Storm gray — selection / highlighted background
  base03 = "56606c"; # Rain gray — comments / inactive elements
  base04 = "8e99a6"; # Mist — muted foreground
  base05 = "d6dde3"; # Puddle silver — primary foreground
  base06 = "e6ebef"; # Puddle silver — bright foreground
  base07 = "f5f7f9"; # White — maximum contrast
  base08 = "d98c86"; # Brick dust — variables / errors
  base09 = "d9a27a"; # Wet clay — numbers / constants
  base0A = "f2c94c"; # Warning-flag yellow — classes / warnings
  base0B = "93b88f"; # Outfield grass — strings / success
  base0C = "8fbcbb"; # Puddle — support / escapes
  base0D = "8fa9c9"; # Tarp blue — functions / links
  base0E = "b39ac4"; # Storm violet — keywords
  base0F = "b0a28f"; # Wet canvas — deprecated / embedded

  # Base24 extensions
  base10 = "151a1f"; # Wet slate — darker background
  base11 = "11161a"; # Wet slate — darkest background
  base12 = "f4a59e"; # Bright brick dust — bright red
  base13 = "ffe6a1"; # Bright warning-flag yellow — bright yellow
  base14 = "acd2a8"; # Bright outfield grass — bright green
  base15 = "a8d6d5"; # Bright puddle — bright cyan
  base16 = "a8c2e3"; # Bright tarp blue — bright blue
  base17 = "cdb3de"; # Bright storm violet — bright magenta
}
