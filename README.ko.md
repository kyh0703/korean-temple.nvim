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
  transparent = false,
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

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

## omp

`extras/omp/korean-temple.json`과 `extras/omp/korean-temple-sky.json`을 `~/.omp/agent/themes/`에 복사하고 테마를 바꿉니다.

```sh
omp config set theme.dark korean-temple
omp config set theme.light korean-temple-sky
```

## 다른 도구

도구마다 다크용 `korean-temple` 파일과 라이트용 `korean-temple-sky` 파일이 있습니다. 표는 다크 기준입니다.

| 도구 | 파일 | 설정 |
| --- | --- | --- |
| Alacritty | [`extras/alacritty`](extras/alacritty) | `~/.config/alacritty/`에 복사하고 `[general]` 아래에 `import = ["~/.config/alacritty/korean-temple.toml"]` 추가 |
| bat | [`extras/bat`](extras/bat) | `$(bat --config-dir)/themes/`에 복사하고 `bat cache --build` 실행 후 `--theme=korean-temple` 사용 |
| delta | [`extras/delta`](extras/delta) | bat 테마를 먼저 설치하고 `~/.config/delta/`에 복사한 뒤, `~/.gitconfig`의 `[include]`에 `path = ~/.config/delta/korean-temple.gitconfig`, `[delta]`에 `features = korean-temple` 추가 |
| fzf | [`extras/fzf`](extras/fzf) | bash나 zsh 설정에서 `korean-temple.sh`를 `source` |
| kitty | [`extras/kitty`](extras/kitty) | `~/.config/kitty/`에 복사하고 `include korean-temple.conf` 추가 |
| lazygit | [`extras/lazygit`](extras/lazygit) | lazygit `config.yml`에 병합 |
| tmux 3.4 이상 | [`extras/tmux`](extras/tmux) | `~/.config/tmux/`에 복사하고 기존 스타일 설정 뒤에 `source-file ~/.config/tmux/korean-temple.conf` 추가 |
| WezTerm | [`extras/wezterm`](extras/wezterm) | `~/.config/wezterm/colors/`에 복사하고 `config.color_scheme = 'korean-temple'` 설정 |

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
