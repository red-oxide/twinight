+++
title = "Install"
description = "Add the flake to your system's inputs."
weight = 1
+++

<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

Add twinight to your system flake's inputs:

```nix
{
  inputs.twinight.url = "github:red-oxide/twinight";
}
```

`github:red-oxide/twinight` follows master. To stay on a release, use its tag,
like `github:red-oxide/twinight/v26.0.0`; the
[changelog](@/reference/changelog.md) lists them.

twinight pins its own inputs with [tack](https://github.com/manic-systems/tack)
rather than flake inputs, so there is nothing to `follows`. It doesn't build
anything heavy: the themes and their app colors are plain Nix, and the modules
use your own nixpkgs.

## Without flakes

The library and the wrapper modules need only a nixpkgs `lib`, so they work
from a plain checkout of the repository too:

```nix
let
  base24 = import "${twinight}/lib" { inherit (pkgs) lib; };
in
base24.themes.harbor
```
