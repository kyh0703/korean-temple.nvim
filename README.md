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
  transparent = true,
  terminal_colors = true, -- colors for :terminal
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    floats = 'normal', -- or 'transparent'
    sidebars = 'normal', -- or 'transparent'
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

By default the editor shows your terminal's background. If your terminal does not use a Korean Temple theme, set `transparent = false` to paint the theme's own background.

`comments`, `keywords`, `functions` and `variables` take any attributes from `:help nvim_set_hl()`. `comments` also covers inlay hints, inline suggestions and inline git blame, so `comments = {}` turns off italics for all of them.

`floats` covers floating windows, completion menus, Telescope and fzf-lua. `sidebars` covers Neo-tree and nvim-tree.

## Plugins

These plugins have their own colors in the theme: blink.cmp, bufferline, Copilot, flash, fzf-lua, gitsigns, indent-blankline, lualine, Mason, mini.nvim, Neo-tree, Neogit, noice, nvim-cmp, nvim-notify, nvim-tree, nvim-treesitter-context, rainbow-delimiters, render-markdown, snacks, Telescope, vim-illuminate and which-key.

Diffview, nvim-dap-ui, todo-comments and Trouble pick up matching colors on their own.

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

## Other tools

Each tool has a dark `korean-temple` file and a light `korean-temple-sky` file. The table shows the dark one.

### Terminals

| Tool | File | Setup |
| --- | --- | --- |
| Alacritty | [`extras/alacritty`](extras/alacritty) | Copy to `~/.config/alacritty/` and add `import = ["~/.config/alacritty/korean-temple.toml"]` under `[general]` |
| foot 1.28+ | [`extras/foot`](extras/foot) | Copy to `~/.config/foot/` and add `include=~/.config/foot/korean-temple.ini`. Include both files to switch between dark and light |
| GNOME Terminal | [`extras/gnome-terminal`](extras/gnome-terminal) | Create a profile, copy its ID, and run `dconf load /org/gnome/terminal/legacy/profiles:/:<ID>/ < korean-temple.dconf` |
| kitty | [`extras/kitty`](extras/kitty) | Copy to `~/.config/kitty/` and add `include korean-temple.conf` |
| Terminator | [`extras/terminator`](extras/terminator) | Merge into `[profiles]` in `~/.config/terminator/config` |
| Termux | [`extras/termux`](extras/termux) | Copy to `~/.termux/colors.properties` and run `termux-reload-settings` |
| Tilix | [`extras/tilix`](extras/tilix) | Copy to `~/.config/tilix/schemes/` and select it in the profile colors |
| WezTerm | [`extras/wezterm`](extras/wezterm) | Copy to `~/.config/wezterm/colors/` and set `config.color_scheme = 'korean-temple'` |
| Windows Terminal | [`extras/windows-terminal`](extras/windows-terminal) | Add to `schemes` in `settings.json` and set `"colorScheme": "korean-temple"` |
| Xfce Terminal | [`extras/xfce4-terminal`](extras/xfce4-terminal) | Copy to `~/.local/share/xfce4/terminal/colorschemes/` and select it in the color presets |
| Xresources | [`extras/xresources`](extras/xresources) | Run `xrdb -merge korean-temple.Xresources` |

### Command line

| Tool | File | Setup |
| --- | --- | --- |
| aerc | [`extras/aerc`](extras/aerc) | Copy to `~/.config/aerc/stylesets/` and set `styleset-name=korean-temple` under `[ui]` |
| bat | [`extras/bat`](extras/bat) | Copy to `$(bat --config-dir)/themes/`, run `bat cache --build`, and use `--theme=korean-temple` |
| delta | [`extras/delta`](extras/delta) | Install the bat theme, copy to `~/.config/delta/`, then in `~/.gitconfig` set `path = ~/.config/delta/korean-temple.gitconfig` under `[include]` and `features = korean-temple` under `[delta]` |
| fish | [`extras/fish`](extras/fish) | `source` `korean-temple.fish` from `config.fish` |
| fish theme | [`extras/fish-theme`](extras/fish-theme) | Or copy to `~/.config/fish/themes/` and run `fish_config theme choose korean-temple` |
| fzf | [`extras/fzf`](extras/fzf) | `source` `korean-temple.sh` from your bash or zsh config |
| GitUI | [`extras/gitui`](extras/gitui) | Copy to `~/.config/gitui/` with the matching file from `extras/bat`, and run `gitui -t korean-temple.ron` |
| lazygit | [`extras/lazygit`](extras/lazygit) | Merge into your lazygit `config.yml` |
| process-compose | [`extras/process-compose`](extras/process-compose) | Copy to `~/.config/process-compose/theme.yaml` and select `Custom Style` as the theme |
| spotify-player | [`extras/spotify-player`](extras/spotify-player) | Append to `~/.config/spotify-player/theme.toml` and set `theme = "korean-temple"` in `app.toml` |
| tmux 3.4+ | [`extras/tmux`](extras/tmux) | Copy to `~/.config/tmux/` and add `source-file ~/.config/tmux/korean-temple.conf` after your own styles |
| Yazi | [`extras/yazi`](extras/yazi) | Copy to `~/.config/yazi/flavors/korean-temple.yazi/flavor.toml`, add the matching file from `extras/bat` as `tmtheme.xml`, and set `dark = "korean-temple"` under `[flavor]` in `theme.toml` |
| Zellij | [`extras/zellij`](extras/zellij) | Copy to `~/.config/zellij/themes/` and set `theme "korean-temple"` |

### Editors, desktop and web

| Tool | File | Setup |
| --- | --- | --- |
| Discord | [`extras/discord`](extras/discord) | Copy to the BetterDiscord or Vencord themes folder. Use the dark file with a dark Discord theme and the light file with the light one |
| dunst | [`extras/dunst`](extras/dunst) | Copy to `~/.config/dunst/dunstrc.d/` |
| Fuzzel | [`extras/fuzzel`](extras/fuzzel) | Copy to `~/.config/fuzzel/` and add `include=~/.config/fuzzel/korean-temple.ini` |
| Helix | [`extras/helix`](extras/helix) | Copy to `~/.config/helix/themes/` and set `theme = "korean-temple"` |
| Prism | [`extras/prism`](extras/prism) | Pass it as `theme` to prism-react-renderer |
| Slack | [`extras/slack`](extras/slack) | Paste the text into the custom theme import in Preferences → Appearance. For the light file, pick Banana under Slack themes first and leave Darker sidebars off. Slack keeps the light sidebar and messages white |
| Sublime Text | [`extras/sublime`](extras/sublime) | Copy to `Packages/User/` and select it as the color scheme |
| Vimium | [`extras/vimium`](extras/vimium) | Paste into `CSS for Vimium UI` in the options |
| zathura | [`extras/zathura`](extras/zathura) | Copy to `~/.config/zathura/` and add `include korean-temple.zathurarc` |

### Changing the colors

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
