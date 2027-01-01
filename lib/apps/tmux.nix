# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# tmux options for the status line, window list, panes, messages, copy mode
# and clock, as { option = value; } for `set -g`.
{ hex, ... }:

theme:
let
  c = hex theme;
  style = fg: bg: "fg=${c.${fg}},bg=${c.${bg}}";
in
{
  status-style = style "base04" "base10";
  status-left-style = style "base00" "base0D";
  status-right-style = style "base04" "base01";
  window-status-style = style "base04" "base10";
  window-status-current-style = style "base00" "base0D";
  window-status-activity-style = style "base0A" "base10";
  window-status-bell-style = style "base00" "base08";
  pane-border-style = "fg=${c.base02}";
  pane-active-border-style = "fg=${c.base0D}";
  display-panes-colour = c.base04;
  display-panes-active-colour = c.base0D;
  message-style = style "base05" "base01";
  message-command-style = style "base0A" "base01";
  mode-style = style "base05" "base02";
  copy-mode-match-style = style "base00" "base0A";
  copy-mode-current-match-style = style "base00" "base13";
  clock-mode-colour = c.base0D;
}
