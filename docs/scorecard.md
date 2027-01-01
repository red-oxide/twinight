<!--
SPDX-FileCopyrightText: 2027 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

## Scorecard

![Scorecard palette and syntax sample](../previews/scorecard.svg)

A dark theme for an old hand-turned scoreboard: board green for the background
and white numerals for the text, with the error lamp for errors, the ball-count
amber and inning-light yellow, hit-lamp green for strings, and the wood of the
frame for deprecated code. Its light variant,
[Scorecard Light](./scorecard-light.md), is the paper scorecard kept in the
stands. Every accent reaches at least 4.5:1 contrast on both the background and
the panels (lowest: 6.03:1 and 5.40:1).

| Slot | Color | Hex | Used for |
| -------- | -------------------------- | -------- | ---------------------------- |
| `base00` | Scoreboard green | `10201a` | Background |
| `base01` | Scoreboard green | `162a22` | Panels, secondary background |
| `base02` | Board green | `24402f` | Selection |
| `base03` | Faded paint | `456452` | Comments, inactive elements |
| `base04` | Weathered white | `93ab9d` | Muted foreground |
| `base05` | Numeral white | `eef0e6` | Foreground |
| `base06` | Numeral white | `f6f7f0` | Bright foreground |
| `base07` | White | `ffffff` | Maximum contrast |
| `base08` | Error lamp | `ff6b5a` | Variables, errors |
| `base09` | Ball-count amber | `ffb347` | Numbers, constants |
| `base0A` | Inning-light yellow | `f4d35e` | Classes, warnings |
| `base0B` | Hit-lamp green | `b5dc7a` | Strings, success |
| `base0C` | Chalk cyan | `8fd3d0` | Support, escapes |
| `base0D` | Pennant blue | `8ab4f8` | Functions, links |
| `base0E` | Pennant pink | `e39ad5` | Keywords |
| `base0F` | Frame wood | `c9a27a` | Deprecated, embedded |
| `base10` | Scoreboard green | `0a1a14` | Darker background |
| `base11` | Scoreboard green | `061610` | Darkest background |
| `base12` | Bright error lamp | `ff9b8c` | Bright red |
| `base13` | Bright inning-light yellow | `ffe796` | Bright yellow |
| `base14` | Bright hit-lamp green | `cff794` | Bright green |
| `base15` | Bright chalk cyan | `a9edea` | Bright cyan |
| `base16` | Bright pennant blue | `b0ceff` | Bright blue |
| `base17` | Bright pennant pink | `feb3ef` | Bright magenta |

For a light variant, see [Scorecard Light](./scorecard-light.md).
