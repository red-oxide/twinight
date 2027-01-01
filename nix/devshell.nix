# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# devfmt's shell plus reuse, the pinned tack, and Python with PyYAML for
# scripts/tinted-schemes.py.
{ inputs, ... }:
{
  perSystem =
    {
      pkgs,
      config,
      system,
      ...
    }:
    {
      devShells.default = pkgs.mkShellNoCC {
        packages = [
          config.treefmt.build.wrapper
          pkgs.just
          pkgs.reuse
          inputs.tack.packages.${system}.tack
          (pkgs.python3.withPackages (ps: [ ps.pyyaml ]))
        ];
      };
    };
}
