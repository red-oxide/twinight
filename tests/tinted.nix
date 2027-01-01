# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# The tinted-theming schemes (lib/tinted.nix, tinted/schemes.json).
{ lib, base24, ... }:

let
  inherit (base24) tinted;
  schemes = builtins.removeAttrs tinted [
    "base16"
    "base24"
    "source"
  ];
  names = builtins.attrNames;
in
{
  # Hundreds of schemes, every one of them a valid theme.
  loaded = builtins.length (names tinted.base16) > 300 && builtins.length (names tinted.base24) > 200;
  valid = builtins.all (theme: builtins.length (names (base24.getColors theme)) == 24) (
    builtins.attrValues schemes
  );

  # Each set holds its own system, with all of that system's colors.
  systems =
    builtins.all (t: t.system == "base16" && !(t ? base10)) (builtins.attrValues tinted.base16)
    && builtins.all (t: t.system == "base24" && t ? base17) (builtins.attrValues tinted.base24);

  # The flat set has every name, taking the Base24 scheme when both exist.
  merged =
    names schemes == lib.unique (lib.sort (a: b: a < b) (names tinted.base16 ++ names tinted.base24))
    && tinted.ayu-dark == tinted.base24.ayu-dark
    && tinted.gruvbox-dark-hard == tinted.base16.gruvbox-dark-hard;

  # Converted as upstream has it: no "#", lowercase.
  converted =
    tinted.base24.dracula.name == "Dracula"
    && tinted.base24.dracula.base00 == "282a36"
    && tinted.base24.dracula.base02 == "44475a"
    && tinted.base16.gruvbox-dark-hard.base00 == "1d2021";

  # A scheme works with the rest of the library, like any custom theme.
  formats = lib.hasPrefix ''system: "base24"'' (base24.toYaml tinted.dracula);

  source =
    tinted.source.repo == "https://github.com/tinted-theming/schemes"
    && builtins.stringLength tinted.source.rev == 40;
}
