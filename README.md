# korean-temple.nvim

English | [한국어](README.ko.md)

A dark Neovim colorscheme inspired by a Korean temple. The background is the jade green of *dancheong*, the painted woodwork under temple eaves, and the text is the color of courtyard sand.

![Neovim preview](assets/preview.jpg)

## Installation

```lua
{
  'kyh0703/korean-temple.nvim',
  lazy = false,
  priority = 1000,
  opts = {},
}
```

```lua
vim.cmd.colorscheme 'korean-temple'
```

Requires Neovim 0.10 or later. Lualine picks up the theme automatically with `theme = 'auto'`.

## Colors

| Role | Color | Inspired by |
| --- | --- | --- |
| Background | `#052c21` | Deep jade |
| Selection | `#0e4937` | Jade |
| Menu selection | `#11533f` | Light jade |
| Text | `#c4b79c` | Courtyard sand |
| Comments | `#799f93` | Faded jade |
| Keywords | `#e47761` | Red pillars |
| Strings | `#91b334` | Dancheong green |
| Properties | `#34b9a7` | Dancheong teal |
| Functions | `#5ba9e0` | Sky |
| Types | `#d4a628` | Ochre |
| Constants | `#e38b3e` | Wood |

Body text keeps a contrast ratio between 7:1 and 9:1. Accents stay at 50% saturation or higher and at least 4.5:1, but never louder than the body text.

## Options

```lua
require('korean-temple').setup {
  transparent = false,
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

## Ghostty

Copy `extras/ghostty/korean-temple` to `~/.config/ghostty/themes/` and set `theme = korean-temple`.

For the translucent look in the preview, add:

```ini
background-opacity = 0.90
background-opacity-cells = true
background-blur-radius = 30
```

## omp

Copy `extras/omp/korean-temple.json` to `~/.omp/agent/themes/` and switch the theme:

```sh
omp config set theme.dark korean-temple
```

## Tests

```sh
nvim -l tests/run.lua
```

## License

[MIT + NO CLAUDE (MITNC-1.0)](LICENSE). You may use, modify, and distribute it on MIT-style terms, but Anthropic and its affiliates are granted no rights. It is not an OSI-approved open source license.
