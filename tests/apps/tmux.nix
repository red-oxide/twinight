# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  tmux = base24.apps.tmux theme;
in
{
  status =
    tmux.status-style == "fg=${hex "base04"},bg=${hex "base10"}"
    && tmux.window-status-current-style == "fg=${hex "base00"},bg=${hex "base0D"}";
  panes = tmux.pane-active-border-style == "fg=${hex "base0D"}";
}
