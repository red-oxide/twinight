# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{ base24, ... }:

{
  apply = theme: _: { settings = base24.apps.swaylock theme; };
}
