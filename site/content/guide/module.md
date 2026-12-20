+++
title = "Pick a theme"
description = "Import the module, choose a theme, and use its colors anywhere in your configuration."
weight = 2
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

The same module is exported for NixOS, as `nixosModules.default`, and Home
Manager, as `homeModules.default`. Import it and name a theme from the
[themes](@/themes/_index.md) page:

```nix
{ inputs, ... }:
{
  imports = [ inputs.twinight.nixosModules.default ];

  base24.theme = "harbor";
}
```

| Option               | Default      | Description                              |
| -------------------- | ------------ | ---------------------------------------- |
| `base24.enable`      | `true`       | expose the theme as `config.lib.base24`  |
| `base24.theme`       | `"birdland"` | a bundled theme's name                   |
| `base24.customTheme` | `null`       | a theme of your own; overrides `theme`   |

## Using the colors

The module itself colors nothing. It exposes the selected theme as
`config.lib.base24`, so the rest of your configuration can use it:

```nix
{ config, ... }:
{
  # "15191b" for Harbor: six hex digits, no "#"
  programs.foo.background = config.lib.base24.colors.base00;

  # "#7fb0c8"
  programs.foo.accent = config.lib.base24.getColorHex "base0D";
}
```

`config.lib.base24.qml` is the theme as a QML singleton, for Quickshell and
other Qt Quick configs.

The next steps color things for you. The [GTK and Qt](@/guide/toolkits.md) and
[boot splash](@/guide/recolors.md) modules import this one and follow
`base24.theme`, so changing it changes them too. The [app](@/guide/apps.md)
wrappers each take a theme of their own, which can be this one.
