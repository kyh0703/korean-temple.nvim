local M = {}

local themes = {
  ['korean-temple'] = {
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
  },
  ['korean-temple-sky'] = {
    bg_dark = '#dee1e5',
    bg = '#e4ecf8',
    bg_float = '#edf3fb',
    bg_line = '#dce5f2',
    bg_visual = '#b8d5fc',
    bg_select = '#a8caf8',
    border = '#a9abaf',

    fg = '#394152',
    fg_dim = '#535660',
    comment = '#67696f',
    gutter = '#888a8f',

    red = '#ac382a',
    orange = '#955205',
    yellow = '#706306',
    green = '#376e20',
    cyan = '#096d6a',
    blue = '#2559b0',
    violet = '#6b4cad',
    magenta = '#a3386a',

    diff_add = '#d1e8cb',
    diff_change = '#cce3f5',
    diff_delete = '#f9d2cc',
    diff_text = '#aed3f3',
  },
}

function M.get(name)
  return vim.deepcopy(themes[name or 'korean-temple'])
end

return M
