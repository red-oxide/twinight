<!--
SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

## Scorecard Light

![Scorecard Light palette and syntax sample](../previews/scorecard-light.svg)

The paper scorecard to [Scorecard](./scorecard.md)'s scoreboard: cream scorecard
paper for the background and pencil graphite for the text, with red ink for
errors, blue ink for functions, and the scoreboard's amber, yellow and green
deepened to ink. Every accent reaches at least 4.5:1 contrast on both the
background and the panels (lowest: 5.03:1 and 4.60:1).

| Slot | Color | Hex | Used for |
| -------- | --------------------------- | -------- | ---------------------------- |
| `base00` | Scorecard paper | `f6f1e3` | Background |
| `base01` | Scorecard paper | `eee7d4` | Panels, secondary background |
| `base02` | Grid print | `e0d6bd` | Selection |
| `base03` | Faint grid | `a39b86` | Comments, inactive elements |
| `base04` | Pencil smudge | `6b6556` | Muted foreground |
| `base05` | Pencil graphite | `2b2b2b` | Foreground |
| `base06` | Pencil graphite | `1f1f1f` | Bright foreground |
| `base07` | Pencil graphite | `121212` | Maximum contrast |
| `base08` | Deep error lamp | `bc3429` | Variables, errors |
| `base09` | Deep ball-count amber | `8f5c00` | Numbers, constants |
| `base0A` | Deep inning-light yellow | `7a6400` | Classes, warnings |
| `base0B` | Deep hit-lamp green | `507007` | Strings, success |
| `base0C` | Deep chalk cyan | `30706e` | Support, escapes |
| `base0D` | Deep pennant blue | `4267a2` | Functions, links |
| `base0E` | Deep pennant pink | `905085` | Keywords |
| `base0F` | Deep frame wood | `82603c` | Deprecated, embedded |
| `base10` | Scorecard paper | `f2eddf` | Darker background |
| `base11` | Scorecard paper | `efeadc` | Darkest background |
| `base12` | Intense error lamp | `ab2119` | Bright red |
| `base13` | Intense inning-light yellow | `6a5600` | Bright yellow |
| `base14` | Intense hit-lamp green | `446100` | Bright green |
| `base15` | Intense chalk cyan | `206260` | Bright cyan |
| `base16` | Intense pennant blue | `345892` | Bright blue |
| `base17` | Intense pennant pink | `804276` | Bright magenta |

For the dark variant, see [Scorecard](./scorecard.md).
