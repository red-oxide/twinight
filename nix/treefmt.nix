# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Languages devfmt formats beyond its defaults (Nix, shell, just, TOML,
# Markdown, JSON, YAML): the website's Zola templates and stylesheet (site/),
# and Python for scripts/.
_: {
  perSystem.treefmt.devfmt = {
    css.enable = true;
    html.enable = true;
    python.enable = true;
  };
}
