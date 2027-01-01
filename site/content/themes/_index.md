+++
title = "Themes"
description = "Thirteen themes, each with a dark and a light variant. Select one for its full palette."
sort_by = "weight"
template = "themes.html"
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

Each card is drawn in its own scheme, the way this site's theme,
[rivet](https://rivet.red-oxide.org), shows it. Every accent in every theme
reaches 4.5:1 contrast on the background, and `nix flake check` tests it.

{{ <schemes link="themes/" /> }}

To use one, set `base24.theme` to its name; see
[Pick a theme](@/guide/module.md).
