# korean-temple.nvim

A dark Neovim colorscheme inspired by a Korean temple.

한국 절(Korean temple)의 색에서 따온 Neovim 다크 컬러스킴입니다. 단청의 옥색을 배경으로, 마당의 모래색을 본문으로 씁니다.

![Neovim 미리보기](assets/preview.jpg)

![omp 미리보기](assets/omp.jpg)

## 모티브

처마의 단청, 붉은 기둥, 모래 마당이 있는 한국 절에서 색을 따왔습니다.

![한국 절(Korean temple)](assets/temple.jpg)

## 설치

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

Neovim 0.10 이상이 필요합니다. lualine은 `theme = 'auto'`로 자동 적용됩니다.

## 색

| 역할 | 색 | 출처 |
| --- | --- | --- |
| 배경 | `#052c21` | 깊은 옥색 |
| 선택 영역 | `#0e4937` | 옥색 |
| 메뉴 선택 | `#11533f` | 밝은 옥색 |
| 본문 | `#c4b79c` | 마당 모래 |
| 주석 | `#70988b` | 바랜 옥색 |
| 키워드 | `#ec6b52` | 붉은 기둥 |
| 문자열 | `#91b334` | 단청 녹색 |
| 속성 | `#34b9a7` | 단청 청록 |
| 함수 | `#5ba9e0` | 하늘 |
| 타입 | `#d4a628` | 황토 |
| 상수 | `#e38b3e` | 나무 |

본문 대비는 7~9:1, 강조색은 채도 50% 이상, 대비 4.5:1 이상이면서 본문보다 낮게 유지합니다.

## 옵션

```lua
require('korean-temple').setup {
  transparent = false,
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}
```

## Ghostty

`extras/ghostty/korean-temple`을 `~/.config/ghostty/themes/`에 복사하고 `theme = korean-temple`로 설정합니다.

미리보기처럼 반투명하게 쓰려면 아래 설정을 더합니다.

```ini
background-opacity = 0.90
background-opacity-cells = true
background-blur-radius = 30
```

## omp

`extras/omp/korean-temple.json`을 `~/.omp/agent/themes/`에 복사하고 테마를 바꿉니다.

```sh
omp config set theme.dark korean-temple
```

## 테스트

```sh
nvim -l tests/run.lua
```

## 라이선스

[MIT + NO CLAUDE (MITNC-1.0)](LICENSE)입니다. MIT처럼 자유롭게 쓰고 고치고 배포할 수 있지만, Anthropic과 그 계열사에는 아무 권리도 주지 않습니다. OSI 승인 오픈소스 라이선스는 아닙니다.
