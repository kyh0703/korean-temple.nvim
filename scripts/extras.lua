local root = vim.fs.dirname(vim.fs.dirname(vim.fs.abspath(debug.getinfo(1, 'S').source:sub(2))))
vim.opt.runtimepath:prepend(root)

local palette = require 'korean-temple.palette'
local check = arg[1] == '--check'

local function read(path)
  local file = io.open(path, 'rb')
  if not file then
    return nil
  end
  local text = file:read '*a'
  file:close()
  return text
end

local function write(path, text)
  vim.fn.mkdir(vim.fs.dirname(path), 'p')
  local file = assert(io.open(path, 'wb'))
  file:write(text)
  file:close()
end

local formats = {
  [''] = function(color)
    return color
  end,
  bare = function(color)
    return color:sub(2)
  end,
  rgb = function(color)
    return ('%d %d %d'):format(tonumber(color:sub(2, 3), 16), tonumber(color:sub(4, 5), 16), tonumber(color:sub(6, 7), 16))
  end,
}

local stale = 0
for template in vim.fs.dir(root .. '/templates') do
  local source = assert(read(root .. '/templates/' .. template), template)
  local tool, extension = template:match '^([^.]+)(.*)$'
  for name, background in pairs { ['korean-temple'] = 'dark', ['korean-temple-sky'] = 'light' } do
    local values = palette.get(name)
    values.name = name
    values.background = background
    values.navigation = background == 'light' and values.bg or values.bg_dark
    local output = source:gsub('%${([%w_]+):?(%a*)}', function(key, format)
      if not values[key] or not formats[format] then
        error(('%s: unknown color %s %s'):format(template, key, format), 0)
      end
      return formats[format](values[key])
    end)
    local path = ('extras/%s/%s%s'):format(tool, name, extension)
    if read(root .. '/' .. path) ~= output then
      stale = stale + 1
      print((check and 'stale ' or 'wrote ') .. path)
      if not check then
        write(root .. '/' .. path, output)
      end
    end
  end
end

os.exit(check and stale > 0 and 1 or 0)
