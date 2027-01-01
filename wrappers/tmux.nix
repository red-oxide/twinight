# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# `set -g` lines at the start of configBefore, so the rest of your config
# can still change them.
{ lib, base24, ... }:

{
  apply = theme: _: {
    configBefore = lib.mkBefore (
      lib.concatStrings (
        lib.mapAttrsToList (option: value: "set -g ${option} \"${value}\"\n") (base24.apps.tmux theme)
      )
    );
  };
}
