# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

set dotenv-load := false

dev := if env("IN_NIX_SHELL", "") == "" { "nix develop --command " } else { "" }

# List available recipes
default:
    @just --list

# Check flake outputs and evaluation
check:
    nix flake check

# Format Nix and other configured files
fmt:
    nix fmt

# Check formatting without modifying files (the flake's treefmt check, run on a copy)
fmt-check:
    nix build --no-link ".#checks.$(nix eval --impure --raw --expr builtins.currentSystem).treefmt"

# Show the flake's outputs
show:
    nix flake show

# Update the pins (tack): all, or the ones named, like `just update nixpkgs`
update *names:
    {{ dev }}tack update {{ names }}

# Show which pins have newer upstream revisions
look:
    {{ dev }}tack look

# Run any other tack command
tack *args:
    {{ dev }}tack {{ args }}

# Check formatting and the flake
verify: fmt-check check

# Regenerate tinted/schemes.json from tinted-theming's newest schemes
# (lib.base24.tinted; the update-tinted workflow does this weekly)
tinted:
    #!/usr/bin/env bash
    set -euo pipefail
    src=$(mktemp -d)
    trap 'rm -rf "$src"' EXIT
    git clone --quiet --depth 1 https://github.com/tinted-theming/schemes "$src"
    {{ dev }}python3 scripts/tinted-schemes.py "$src" tinted/schemes.json

# The website (site/, twinight.red-oxide.org) builds with the Zola in the `site`
# dev shell; CI checks it is the version Cloudflare Pages builds with.
zola := "nix develop .#site --command zola --root site"

# Serve the website at http://127.0.0.1:1111, rebuilding on changes
site-serve:
    git submodule update --init site/themes/rivet
    {{ zola }} serve

# Build the website into site/public
site-build:
    git submodule update --init site/themes/rivet
    {{ zola }} build

# Pull the newest rivet into site/themes/rivet (commit the result)
site-update-rivet:
    git submodule update --init --remote site/themes/rivet
