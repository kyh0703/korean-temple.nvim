local M = {}

function M.get(name)
  local c = require('korean-temple.palette').get(name)

  local function mode(color)
    return {
      a = { fg = c.bg_dark, bg = color, gui = 'bold' },
      b = { fg = c.fg, bg = c.bg_visual },
      c = { fg = c.fg_dim, bg = c.bg_dark },
    }
  end

  return {
    normal = mode(c.red),
    insert = mode(c.green),
    visual = mode(c.violet),
    replace = mode(c.orange),
    command = mode(c.yellow),
    terminal = mode(c.cyan),
    inactive = {
      a = { fg = c.comment, bg = c.bg_dark },
      b = { fg = c.comment, bg = c.bg_dark },
      c = { fg = c.comment, bg = c.bg_dark },
    },
  }
end

return M
