+++
title = "Your own theme"
description = "Use a theme of your own, or one from the tinted gallery, with the module, the wrappers and the library."
weight = 6
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

A theme is a flat attrset of the colors `base00`–`base17`, as six hex digits
without a `#`, plus an optional `name`, `author` and `variant` (`"dark"`, the
default, or `"light"`). Give one to the module in place of a bundled name:

```nix
{
  base24.customTheme = {
    name = "My Theme";
    variant = "dark";
    base00 = "181818"; # background
    base01 = "282828";
    base02 = "383838";
    base03 = "585858";
    base04 = "b8b8b8";
    base05 = "d8d8d8"; # foreground
    base06 = "e8e8e8";
    base07 = "f8f8f8";
    base08 = "ab4642"; # red
    base09 = "dc9656"; # orange
    base0A = "f7ca88"; # yellow
    base0B = "a1b56c"; # green
    base0C = "86c1b9"; # cyan
    base0D = "7cafc2"; # blue
    base0E = "ba8baf"; # magenta
    base0F = "a16946"; # brown
    base10 = "101010"; # darker background
    base11 = "0c0c0c"; # darkest background
    base12 = "d0605c"; # bright red
    base13 = "fbd9a6"; # bright yellow
    base14 = "bbcf88"; # bright green
    base15 = "a3d5cd"; # bright cyan
    base16 = "9cc8da"; # bright blue
    base17 = "d3a9ca"; # bright magenta
  };
}
```

`customTheme` wins over `theme`, and everything that follows the module, the
toolkits and the recolors, uses it. A wrapper takes the same attrset as its
`base24.theme`.

## Base16 themes

A Base16 theme, with only `base00`–`base0F`, works too. The missing colors fall
back: `base10` and `base11` to `base00`, and `base12`–`base17` to the matching
normal accent, so it looks like a plain Base16 mapping.

## From the tinted gallery

You don't have to write one: `lib.base24.tinted` has every Base16 and Base24
scheme in the [tinted gallery](https://tinted-theming.github.io/tinted-gallery/),
over 500 of them from
[tinted-theming/schemes](https://github.com/tinted-theming/schemes), keyed by
its name there. Each is a theme attrset, so it goes where your own would:

```nix
{ inputs, ... }:
{
  base24.customTheme = inputs.twinight.lib.base24.tinted.gruvbox-dark-hard;
}
```

A wrapper takes it as its `base24.theme` the same way. Where a scheme comes in
both systems, `tinted.<name>` is the Base24 one; `tinted.base16.<name>` and
`tinted.base24.<name>` pick one, and `tinted.source` names the upstream commit
the data came from. twinight refreshes the collection weekly.

These are other people's schemes, kept apart from twinight's own themes, so
they don't carry the 4.5:1 contrast promise. To check one yourself, use
`contrastRatio`, below.

## Checking it

`lib.base24.normalizeTheme` fills in the fallbacks and throws on a missing or
malformed color, and `contrastRatio` gives the WCAG contrast between two
colors, the test every bundled theme passes at 4.5:1:

```sh
nix eval --impure --expr '
  let b = (builtins.getFlake "github:red-oxide/twinight").lib.base24;
  in b.contrastRatio "7fb0c8" "15191b"'
```

To bundle a theme in twinight itself, see the
[repository's README](https://github.com/red-oxide/twinight#development).
