# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# The tinted-theming gallery (https://tinted-theming.github.io/tinted-gallery/)
# as twinight themes: every Base16 and Base24 scheme in
# https://github.com/tinted-theming/schemes, keyed by its file name there.
#
#   tinted.<name>          the scheme, the Base24 one when both exist
#   tinted.base16.<name>   only the Base16 schemes
#   tinted.base24.<name>   only the Base24 schemes
#   tinted.source          { repo, rev, date } the data was generated from
#
# Each is a plain theme attrset, so it goes anywhere a custom theme does:
# `base24.customTheme`, a wrapper's `base24.theme`, or the format converters.
# They're other people's schemes, kept apart from the bundled themes and not
# held to their contrast test. The data is tinted/schemes.json, regenerated
# by scripts/tinted-schemes.py (weekly, in the update-tinted workflow).
{ lib }:

let
  data = lib.importJSON ../tinted/schemes.json;
in
data.base16
// data.base24
// {
  inherit (data) base16 base24 source;
}
