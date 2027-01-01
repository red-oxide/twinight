# SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

"""Convert tinted-theming's schemes into tinted/schemes.json.

Usage: tinted-schemes.py SCHEMES_CHECKOUT OUTPUT_JSON

SCHEMES_CHECKOUT is a git checkout of
https://github.com/tinted-theming/schemes. Its base16/ and base24/ YAML
files become themes in twinight's format (six lowercase hex digits, no
"#"), keyed by file name. Tinted8 schemes use a different format and are
skipped, as is any file that isn't a valid Base16 or Base24 scheme (each is
reported on stderr).
"""

import json
import re
import subprocess
import sys
from pathlib import Path

import yaml

HEX = re.compile(r"^#?([0-9a-fA-F]{6})$")
BASE16 = [f"base0{d}" for d in "0123456789ABCDEF"]
BASE24 = BASE16 + [f"base1{d}" for d in "01234567"]


def convert(path: Path, system: str) -> dict:
    data = yaml.safe_load(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict) or data.get("system", system) != system:
        raise ValueError(f"not a {system} scheme")
    palette = data.get("palette") or {}
    theme = {
        "name": str(data.get("name") or path.stem),
        "author": str(data.get("author") or "unknown"),
        "variant": str(data.get("variant") or "dark"),
        "system": system,
    }
    if theme["variant"] not in ("dark", "light"):
        raise ValueError(f"variant {theme['variant']!r}")
    for key in BASE24 if system == "base24" else BASE16:
        match = HEX.match(str(palette.get(key, "")).strip())
        if not match:
            raise ValueError(f"{key} = {palette.get(key)!r}")
        theme[key] = match.group(1).lower()
    return theme


def main() -> int:
    checkout, output = Path(sys.argv[1]), Path(sys.argv[2])

    def git(*args: str) -> str:
        return subprocess.run(
            ["git", "-C", str(checkout), *args],
            check=True,
            capture_output=True,
            text=True,
        ).stdout.strip()

    result = {
        "source": {
            "repo": "https://github.com/tinted-theming/schemes",
            "rev": git("rev-parse", "HEAD"),
            "date": git("log", "-1", "--format=%cs"),
        }
    }
    skipped = 0
    for system in ("base16", "base24"):
        schemes = {}
        for path in sorted((checkout / system).glob("*.yaml")):
            try:
                schemes[path.stem] = convert(path, system)
            except (OSError, ValueError, TypeError, yaml.YAMLError) as err:
                print(f"skipped {system}/{path.name}: {err}", file=sys.stderr)
                skipped += 1
        result[system] = schemes

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print(
        f"{len(result['base16'])} base16 and {len(result['base24'])} base24 schemes"
        f" from {result['source']['rev'][:7]}, {skipped} skipped",
        file=sys.stderr,
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
