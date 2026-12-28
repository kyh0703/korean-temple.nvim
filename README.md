# Korean Temple

English | [한국어](README.ko.md)

A Neovim colorscheme inspired by a Korean temple, in dark and light. The dark background is the jade green of *dancheong*, the painted woodwork under temple eaves, and the text is the color of courtyard sand. The light theme takes its colors from Naksansa, a temple on the east coast: the sky for the background and the granite Haesu Gwaneum statue for the grays.

![Neovim preview, dark](assets/preview.jpg)

![Neovim preview, light](assets/preview-light.jpg)

## Installation

```lua
{
  'kyh0703/korean-temple.nvim',
  version = '*',
  lazy = false,
  priority = 1000,
  opts = {},
}
```

```lua
vim.cmd.colorscheme 'korean-temple' -- dark
vim.cmd.colorscheme 'korean-temple-sky' -- light
```

Requires Neovim 0.10 or later. Lualine picks up the theme automatically with `theme = 'auto'`.

## Colors

### Dark: `korean-temple`

| Role | Color | Inspired by |
| --- | --- | --- |
| Background | `#052c21` | Deep jade |
| Selection | `#0e4937` | Jade |
| Menu selection | `#11533f` | Light jade |
| Text | `#c4b79c` | Courtyard sand |
| Comments | `#7e958c` | Faded jade |
| Keywords | `#d97356` | Red pillars |
| Strings | `#91b334` | Dancheong green |
| Properties | `#34b9a7` | Dancheong teal |
| Functions | `#5ba9e0` | Sky |
| Types | `#d4a628` | Ochre |
| Constants | `#e38b3e` | Wood |

### Light: `korean-temple-sky`

| Role | Color | Inspired by |
| --- | --- | --- |
| Background | `#e4ecf8` | Pale sky |
| Selection | `#b8d5fc` | Sky |
| Menu selection | `#a8caf8` | Bright sky |
| Status line | `#dee1e5` | Sunlit statue |
| Text | `#394152` | Ink |
| Comments | `#67696f` | Shaded statue |
| Keywords | `#ac382a` | Red pillars |
| Strings | `#376e20` | Pine |
| Properties | `#096d6a` | Dancheong teal |
| Functions | `#2559b0` | Deep sky |
| Types | `#706306` | Ochre |
| Constants | `#955205` | Wood |

In both themes, body text keeps a contrast ratio between 7:1 and 9:1, and accents stay at 4.5:1 or higher but never louder than the body text.

## Options

```lua
require('korean-temple').setup {
  transparent = false,
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

## Ghostty

Copy `extras/ghostty/korean-temple` and `extras/ghostty/korean-temple-sky` to `~/.config/ghostty/themes/` and set `theme = korean-temple` or `theme = korean-temple-sky`. To follow the system appearance:

```ini
theme = light:korean-temple-sky,dark:korean-temple
```

For the translucent look in the preview, add:

```ini
background-opacity = 0.90
background-opacity-cells = true
background-blur-radius = 30
```

## omp

Copy `extras/omp/korean-temple.json` and `extras/omp/korean-temple-sky.json` to `~/.omp/agent/themes/` and switch the themes:

```sh
omp config set theme.dark korean-temple
omp config set theme.light korean-temple-sky
```

## Other tools

Each tool has a dark `korean-temple` file and a light `korean-temple-sky` file. The table shows the dark one.

| Tool | File | Setup |
| --- | --- | --- |
| Alacritty | [`extras/alacritty`](extras/alacritty) | Copy to `~/.config/alacritty/` and add `import = ["~/.config/alacritty/korean-temple.toml"]` under `[general]` |
| bat | [`extras/bat`](extras/bat) | Copy to `$(bat --config-dir)/themes/`, run `bat cache --build`, and use `--theme=korean-temple` |
| delta | [`extras/delta`](extras/delta) | Install the bat theme, copy to `~/.config/delta/`, then in `~/.gitconfig` set `path = ~/.config/delta/korean-temple.gitconfig` under `[include]` and `features = korean-temple` under `[delta]` |
| fzf | [`extras/fzf`](extras/fzf) | `source` `korean-temple.sh` from your bash or zsh config |
| kitty | [`extras/kitty`](extras/kitty) | Copy to `~/.config/kitty/` and add `include korean-temple.conf` |
| lazygit | [`extras/lazygit`](extras/lazygit) | Merge into your lazygit `config.yml` |
| tmux 3.4+ | [`extras/tmux`](extras/tmux) | Copy to `~/.config/tmux/` and add `source-file ~/.config/tmux/korean-temple.conf` after your own styles |
| WezTerm | [`extras/wezterm`](extras/wezterm) | Copy to `~/.config/wezterm/colors/` and set `config.color_scheme = 'korean-temple'` |

The files in `extras/` are generated. To change one, edit its template in `templates/` or the palette and run:

```sh
nvim -l scripts/extras.lua
```

## Tests

```sh
nvim -l tests/run.lua
```

## License

[MIT + NO CLAUDE (MITNC-1.0)](LICENSE). You may use, modify, and distribute it on MIT-style terms, but Anthropic and its affiliates are granted no rights. It is not an OSI-approved open source license.
