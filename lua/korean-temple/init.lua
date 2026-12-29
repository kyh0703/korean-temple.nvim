local M = {}

local defaults = {
  transparent = true,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = {},
    functions = {},
    variables = {},
    floats = 'normal',
    sidebars = 'normal',
  },
  on_colors = function() end,
  on_highlights = function() end,
}

local options = defaults

function M.setup(opts)
  options = vim.tbl_extend('force', defaults, opts or {})
  options.styles = vim.tbl_extend('force', defaults.styles, options.styles)
end

local function set_terminal_colors(c)
  local ansi = {
    c.bg_dark,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.magenta,
    c.cyan,
    c.fg_dim,
    c.comment,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.magenta,
    c.cyan,
    c.fg,
  }
  for index, color in ipairs(ansi) do
    vim.g['terminal_color_' .. index - 1] = color
  end
end

function M.load(name, background)
  local colors = require('korean-temple.palette').get(name)
  options.on_colors(colors)
  local highlights = require('korean-temple.groups').get(colors, options)
  options.on_highlights(highlights, colors)

  if vim.o.background ~= background then
    vim.o.background = background
  end
  vim.cmd 'highlight clear'
  vim.o.termguicolors = true
  vim.g.colors_name = name

  for group, spec in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  if options.terminal_colors then
    set_terminal_colors(colors)
  end
end

return M
