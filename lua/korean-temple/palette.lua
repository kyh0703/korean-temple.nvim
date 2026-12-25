local M = {}

local colors = {
  bg_dark = '#042017',
  bg = '#052c21',
  bg_float = '#073527',
  bg_line = '#093b2c',
  bg_visual = '#0e4937',
  bg_select = '#11533f',
  border = '#276854',

  fg = '#c4b79c',
  fg_dim = '#a59a7f',
  comment = '#7e958c',
  gutter = '#477e6d',

  red = '#d97356',
  orange = '#e38b3e',
  yellow = '#d4a628',
  green = '#91b334',
  cyan = '#34b9a7',
  blue = '#5ba9e0',
  violet = '#9d8fe3',
  magenta = '#db78a1',

  diff_add = '#14431b',
  diff_change = '#163341',
  diff_delete = '#3b1b16',
  diff_text = '#1d465d',
}

function M.get()
  return vim.deepcopy(colors)
end

return M
