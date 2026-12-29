# Korean Temple

[English](README.md) | 한국어

한국 절(Korean temple)의 색에서 따온 Neovim 컬러스킴입니다. 다크와 라이트가 있습니다. 다크는 단청의 옥색을 배경으로, 마당의 모래색을 본문으로 씁니다. 라이트는 동해안의 절 낙산사에서 색을 가져와 하늘을 배경으로, 해수관음상의 화강암색을 회색 계열로 씁니다.

![Neovim 다크 미리보기](assets/preview.jpg)

![Neovim 라이트 미리보기](assets/preview-light.jpg)

## 설치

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
vim.cmd.colorscheme 'korean-temple' -- 다크
vim.cmd.colorscheme 'korean-temple-sky' -- 라이트
```

Neovim 0.10 이상이 필요합니다. lualine은 `theme = 'auto'`로 자동 적용됩니다.

## 색

### 다크: `korean-temple`

| 역할 | 색 | 출처 |
| --- | --- | --- |
| 배경 | `#052c21` | 깊은 옥색 |
| 선택 영역 | `#0e4937` | 옥색 |
| 메뉴 선택 | `#11533f` | 밝은 옥색 |
| 본문 | `#c4b79c` | 마당 모래 |
| 주석 | `#7e958c` | 바랜 옥색 |
| 키워드 | `#d97356` | 붉은 기둥 |
| 문자열 | `#91b334` | 단청 녹색 |
| 속성 | `#34b9a7` | 단청 청록 |
| 함수 | `#5ba9e0` | 하늘 |
| 타입 | `#d4a628` | 황토 |
| 상수 | `#e38b3e` | 나무 |

### 라이트: `korean-temple-sky`

| 역할 | 색 | 출처 |
| --- | --- | --- |
| 배경 | `#e4ecf8` | 옅은 하늘 |
| 선택 영역 | `#b8d5fc` | 하늘 |
| 메뉴 선택 | `#a8caf8` | 밝은 하늘 |
| 상태줄 | `#dee1e5` | 햇빛 받은 해수관음상 |
| 본문 | `#394152` | 먹 |
| 주석 | `#67696f` | 그늘진 해수관음상 |
| 키워드 | `#ac382a` | 붉은 기둥 |
| 문자열 | `#376e20` | 소나무 |
| 속성 | `#096d6a` | 단청 청록 |
| 함수 | `#2559b0` | 짙은 하늘 |
| 타입 | `#706306` | 황토 |
| 상수 | `#955205` | 나무 |

두 테마 모두 본문 대비는 7~9:1, 강조색 대비는 4.5:1 이상이면서 본문보다 낮게 유지합니다.

## 옵션

```lua
require('korean-temple').setup {
  transparent = true,
  terminal_colors = true, -- :terminal 색
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    floats = 'normal', -- 또는 'transparent'
    sidebars = 'normal', -- 또는 'transparent'
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

기본값에서는 터미널 배경이 그대로 보입니다. 터미널에 Korean Temple 테마를 쓰지 않는다면 `transparent = false`로 테마 배경을 칠하세요.

`comments`, `keywords`, `functions`, `variables`에는 `:help nvim_set_hl()`의 속성을 넣습니다. `comments`는 인레이 힌트, 인라인 제안, 줄 옆 git blame에도 적용되므로 `comments = {}`로 두면 기울임꼴이 모두 꺼집니다.

`floats`는 플로팅 창, 자동 완성 메뉴, Telescope, fzf-lua에, `sidebars`는 Neo-tree와 nvim-tree에 적용됩니다.

## 플러그인

다음 플러그인은 테마에 전용 색이 있습니다. blink.cmp, bufferline, Copilot, flash, fzf-lua, gitsigns, indent-blankline, lualine, Mason, mini.nvim, Neo-tree, Neogit, noice, nvim-cmp, nvim-notify, nvim-tree, nvim-treesitter-context, rainbow-delimiters, render-markdown, snacks, Telescope, vim-illuminate, which-key

Diffview, nvim-dap-ui, todo-comments, Trouble는 따로 설정하지 않아도 테마 색을 따라갑니다.

## Ghostty

`extras/ghostty/korean-temple`과 `extras/ghostty/korean-temple-sky`를 `~/.config/ghostty/themes/`에 복사하고 `theme = korean-temple` 또는 `theme = korean-temple-sky`로 설정합니다. 시스템 화면 모드를 따라가려면 다음과 같이 씁니다.

```ini
theme = light:korean-temple-sky,dark:korean-temple
```

미리보기처럼 반투명하게 쓰려면 아래 설정을 더합니다.

```ini
background-opacity = 0.90
background-opacity-cells = true
background-blur-radius = 30
```

## 다른 도구

도구마다 다크용 `korean-temple` 파일과 라이트용 `korean-temple-sky` 파일이 있습니다. 표는 다크 기준입니다.

### 터미널

| 도구 | 파일 | 설정 |
| --- | --- | --- |
| Alacritty | [`extras/alacritty`](extras/alacritty) | `~/.config/alacritty/`에 복사하고 `[general]` 아래에 `import = ["~/.config/alacritty/korean-temple.toml"]` 추가 |
| foot 1.28 이상 | [`extras/foot`](extras/foot) | `~/.config/foot/`에 복사하고 `include=~/.config/foot/korean-temple.ini` 추가. 두 파일을 모두 넣으면 다크와 라이트를 전환할 수 있음 |
| GNOME Terminal | [`extras/gnome-terminal`](extras/gnome-terminal) | 프로필을 만들어 ID를 복사한 뒤 `dconf load /org/gnome/terminal/legacy/profiles:/:<ID>/ < korean-temple.dconf` 실행 |
| kitty | [`extras/kitty`](extras/kitty) | `~/.config/kitty/`에 복사하고 `include korean-temple.conf` 추가 |
| Terminator | [`extras/terminator`](extras/terminator) | `~/.config/terminator/config`의 `[profiles]`에 병합 |
| Termux | [`extras/termux`](extras/termux) | `~/.termux/colors.properties`로 복사하고 `termux-reload-settings` 실행 |
| Tilix | [`extras/tilix`](extras/tilix) | `~/.config/tilix/schemes/`에 복사하고 프로필 색상에서 선택 |
| WezTerm | [`extras/wezterm`](extras/wezterm) | `~/.config/wezterm/colors/`에 복사하고 `config.color_scheme = 'korean-temple'` 설정 |
| Windows Terminal | [`extras/windows-terminal`](extras/windows-terminal) | `settings.json`의 `schemes`에 추가하고 `"colorScheme": "korean-temple"` 설정 |
| Xfce Terminal | [`extras/xfce4-terminal`](extras/xfce4-terminal) | `~/.local/share/xfce4/terminal/colorschemes/`에 복사하고 색상 프리셋에서 선택 |
| Xresources | [`extras/xresources`](extras/xresources) | `xrdb -merge korean-temple.Xresources` 실행 |

### 명령줄 도구

| 도구 | 파일 | 설정 |
| --- | --- | --- |
| aerc | [`extras/aerc`](extras/aerc) | `~/.config/aerc/stylesets/`에 복사하고 `[ui]`에 `styleset-name=korean-temple` 설정 |
| bat | [`extras/bat`](extras/bat) | `$(bat --config-dir)/themes/`에 복사하고 `bat cache --build` 실행 후 `--theme=korean-temple` 사용 |
| delta | [`extras/delta`](extras/delta) | bat 테마를 먼저 설치하고 `~/.config/delta/`에 복사한 뒤, `~/.gitconfig`의 `[include]`에 `path = ~/.config/delta/korean-temple.gitconfig`, `[delta]`에 `features = korean-temple` 추가 |
| fish | [`extras/fish`](extras/fish) | `config.fish`에서 `korean-temple.fish`를 `source` |
| fish theme | [`extras/fish-theme`](extras/fish-theme) | 또는 `~/.config/fish/themes/`에 복사하고 `fish_config theme choose korean-temple` 실행 |
| fzf | [`extras/fzf`](extras/fzf) | bash나 zsh 설정에서 `korean-temple.sh`를 `source` |
| GitUI | [`extras/gitui`](extras/gitui) | `extras/bat`의 같은 이름 파일과 함께 `~/.config/gitui/`에 복사하고 `gitui -t korean-temple.ron` 실행 |
| lazygit | [`extras/lazygit`](extras/lazygit) | lazygit `config.yml`에 병합 |
| process-compose | [`extras/process-compose`](extras/process-compose) | `~/.config/process-compose/theme.yaml`로 복사하고 테마에서 `Custom Style` 선택 |
| spotify-player | [`extras/spotify-player`](extras/spotify-player) | `~/.config/spotify-player/theme.toml`에 덧붙이고 `app.toml`에 `theme = "korean-temple"` 설정 |
| tmux 3.4+ | [`extras/tmux`](extras/tmux) | `~/.config/tmux/`에 복사하고 기존 스타일 설정 뒤에 `source-file ~/.config/tmux/korean-temple.conf` 추가 |
| Yazi | [`extras/yazi`](extras/yazi) | `~/.config/yazi/flavors/korean-temple.yazi/flavor.toml`로 복사하고 `extras/bat`의 같은 이름 파일을 `tmtheme.xml`로 넣은 뒤, `theme.toml`의 `[flavor]`에 `dark = "korean-temple"` 설정 |
| Zellij | [`extras/zellij`](extras/zellij) | `~/.config/zellij/themes/`에 복사하고 `theme "korean-temple"` 설정 |

### 에디터·데스크톱·웹

| 도구 | 파일 | 설정 |
| --- | --- | --- |
| Discord | [`extras/discord`](extras/discord) | BetterDiscord나 Vencord의 테마 폴더에 복사. 다크 파일은 Discord 다크 테마, 라이트 파일은 라이트 테마와 함께 사용 |
| dunst | [`extras/dunst`](extras/dunst) | `~/.config/dunst/dunstrc.d/`에 복사 |
| Fuzzel | [`extras/fuzzel`](extras/fuzzel) | `~/.config/fuzzel/`에 복사하고 `include=~/.config/fuzzel/korean-temple.ini` 추가 |
| Helix | [`extras/helix`](extras/helix) | `~/.config/helix/themes/`에 복사하고 `theme = "korean-temple"` 설정 |
| Prism | [`extras/prism`](extras/prism) | prism-react-renderer의 `theme`으로 전달 |
| Slack | [`extras/slack`](extras/slack) | 환경설정 → 모양의 사용자 지정 테마 가져오기에 붙여넣기. 라이트 파일은 Slack 테마에서 Banana를 먼저 고르고 Darker sidebars는 끄기. 라이트의 사이드바와 대화 영역은 Slack이 흰색으로 고정 |
| Sublime Text | [`extras/sublime`](extras/sublime) | `Packages/User/`에 복사하고 색 구성표로 선택 |
| Vimium | [`extras/vimium`](extras/vimium) | 옵션의 `CSS for Vimium UI`에 붙여넣기 |
| zathura | [`extras/zathura`](extras/zathura) | `~/.config/zathura/`에 복사하고 `include korean-temple.zathurarc` 추가 |

### 색 바꾸기

`extras/`의 파일은 생성된 결과입니다. 바꾸려면 `templates/`의 템플릿이나 팔레트를 고친 뒤 실행합니다.

```sh
nvim -l scripts/extras.lua
```

## 테스트

```sh
nvim -l tests/run.lua
```

## 라이선스

[MIT + NO CLAUDE (MITNC-1.0)](LICENSE)입니다. MIT처럼 자유롭게 쓰고 고치고 배포할 수 있지만, Anthropic과 그 계열사에는 아무 권리도 주지 않습니다. OSI 승인 오픈소스 라이선스는 아닙니다.
