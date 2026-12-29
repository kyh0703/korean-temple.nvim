local root = vim.fs.dirname(vim.fs.dirname(vim.fs.abspath(debug.getinfo(1, 'S').source:sub(2))))
vim.opt.runtimepath:prepend(root)
vim.o.termguicolors = true

local accents = { 'red', 'orange', 'yellow', 'green', 'cyan', 'blue', 'violet', 'magenta' }

local function channels(color)
  if type(color) == 'string' then
    color = tonumber(color:sub(2), 16)
  end
  local result = {}
  for index, shift in ipairs { 65536, 256, 1 } do
    local value = math.floor(color / shift) % 256 / 255
    result[index] = value <= 0.04045 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
  end
  return result
end

local function luminance(color)
  local c = channels(color)
  return 0.2126 * c[1] + 0.7152 * c[2] + 0.0722 * c[3]
end

local function contrast(a, b)
  local x, y = luminance(a), luminance(b)
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end

local function oklab(color)
  local c = channels(color)
  local l = (0.4122214708 * c[1] + 0.5363325363 * c[2] + 0.0514459929 * c[3]) ^ (1 / 3)
  local m = (0.2119034982 * c[1] + 0.6806995451 * c[2] + 0.1073969566 * c[3]) ^ (1 / 3)
  local s = (0.0883024619 * c[1] + 0.2817188376 * c[2] + 0.6299787005 * c[3]) ^ (1 / 3)
  return {
    0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s,
    1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s,
    0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s,
  }
end

local function distance(a, b)
  local x, y = oklab(a), oklab(b)
  return math.sqrt((x[1] - y[1]) ^ 2 + (x[2] - y[2]) ^ 2 + (x[3] - y[3]) ^ 2)
end

local function hue_saturation(color)
  local r, g, b = math.floor(color / 65536) % 256 / 255, math.floor(color / 256) % 256 / 255, color % 256 / 255
  local high, low = math.max(r, g, b), math.min(r, g, b)
  local delta = high - low
  if delta == 0 then
    return 0, 0
  end
  local hue = high == r and (g - b) / delta % 6 or high == g and (b - r) / delta + 2 or (r - g) / delta + 4
  return hue * 60, delta / (1 - math.abs(high + low - 1))
end

local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function between(value, low, high, label)
  assert(value >= low and value <= high, ('%s: %.2f not in %.2f..%.2f'):format(label, value, low, high))
end

local function load(options, name)
  require('korean-temple').setup(vim.tbl_extend('force', { transparent = false }, options or {}))
  vim.cmd.colorscheme(name or 'korean-temple')
end

local function each_theme(check)
  return function()
    for _, name in ipairs { 'korean-temple', 'korean-temple-sky' } do
      load(nil, name)
      local ok, err = pcall(check, name)
      assert(ok, name .. ': ' .. tostring(err))
    end
  end
end

local function read_extra(path)
  return table.concat(vim.fn.readfile(root .. '/extras/' .. path), '\n')
end

local ansi_names = { 'black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white' }

local function numbered_colors(text, pattern)
  local ansi = {}
  for index, color in ('\n' .. text):gmatch(pattern) do
    ansi[tonumber(index)] = color
  end
  return ansi
end

local function listed_colors(text)
  local ansi, index = {}, 0
  for color in text:gmatch '#%x+' do
    ansi[index] = color
    index = index + 1
  end
  return ansi
end

local terminals = {
  ghostty = function(theme)
    local text, ansi = read_extra('ghostty/' .. theme), {}
    for index, color in text:gmatch 'palette = (%d+)=(#%x+)' do
      ansi[tonumber(index)] = color
    end
    return ansi, text:match '\nbackground = (#%x+)', text:match '\nforeground = (#%x+)'
  end,
  kitty = function(theme)
    local text, ansi = '\n' .. read_extra('kitty/' .. theme .. '.conf'), {}
    for index, color in text:gmatch '\ncolor(%d+) (#%x+)' do
      ansi[tonumber(index)] = color
    end
    return ansi, text:match '\nbackground (#%x+)', text:match '\nforeground (#%x+)'
  end,
  alacritty = function(theme)
    local text, ansi = read_extra('alacritty/' .. theme .. '.toml'), {}
    for offset, section in pairs { [0] = 'normal', [8] = 'bright' } do
      local body = text:match('%[colors%.' .. section .. '%]\n([^%[]*)')
      for index, name in ipairs(ansi_names) do
        ansi[offset + index - 1] = body:match(name .. ' = "(#%x+)"')
      end
    end
    local primary = text:match '%[colors%.primary%]\n([^%[]*)'
    return ansi, primary:match 'background = "(#%x+)"', primary:match 'foreground = "(#%x+)"'
  end,
  wezterm = function(theme)
    local text, ansi = read_extra('wezterm/' .. theme .. '.toml'), {}
    for offset, key in pairs { [0] = 'ansi', [8] = 'brights' } do
      local index = offset
      for color in text:match('\n' .. key .. ' = %[([^%]]*)%]'):gmatch '#%x+' do
        ansi[index] = color
        index = index + 1
      end
    end
    return ansi, text:match '\nbackground = "(#%x+)"', text:match '\nforeground = "(#%x+)"'
  end,
  foot = function(theme)
    local text, ansi = read_extra('foot/' .. theme .. '.ini'), {}
    assert(text:match '^%[colors%-(%a+)%]' == vim.o.background, 'foot section does not match the background')
    for offset, key in pairs { [0] = 'regular', [8] = 'bright' } do
      for index, color in text:gmatch('\n' .. key .. '(%d)=(%x+)') do
        ansi[offset + tonumber(index)] = '#' .. color
      end
    end
    return ansi, '#' .. text:match '\nbackground=(%x+)', '#' .. text:match '\nforeground=(%x+)'
  end,
  ['gnome-terminal'] = function(theme)
    local text = read_extra('gnome-terminal/' .. theme .. '.dconf')
    return listed_colors(text:match '\npalette=([^\n]*)'), text:match "\nbackground%-color='(#%x+)'", text:match "\nforeground%-color='(#%x+)'"
  end,
  ['spotify-player'] = function(theme)
    local text, ansi = read_extra('spotify-player/' .. theme .. '.toml'), {}
    for offset, prefix in pairs { [0] = '', [8] = 'bright_' } do
      for index, name in ipairs(ansi_names) do
        ansi[offset + index - 1] = text:match('\n' .. prefix .. name .. ' = "(#%x+)"')
      end
    end
    return ansi, text:match '\nbackground = "(#%x+)"', text:match '\nforeground = "(#%x+)"'
  end,
  terminator = function(theme)
    local text = read_extra('terminator/' .. theme .. '.conf')
    return listed_colors(text:match 'palette = ([^\n]*)'), text:match 'background_color = "(#%x+)"', text:match 'foreground_color = "(#%x+)"'
  end,
  termux = function(theme)
    local text = read_extra('termux/' .. theme .. '.properties')
    return numbered_colors(text, '\ncolor(%d+)=(#%x+)'), text:match 'background=(#%x+)', text:match 'foreground=(#%x+)'
  end,
  tilix = function(theme)
    local scheme = vim.json.decode(read_extra('tilix/' .. theme .. '.json'))
    return listed_colors(table.concat(scheme.palette)), scheme['background-color'], scheme['foreground-color']
  end,
  ['windows-terminal'] = function(theme)
    local scheme, ansi = vim.json.decode(read_extra('windows-terminal/' .. theme .. '.json')), {}
    for index, name in ipairs { 'black', 'red', 'green', 'yellow', 'blue', 'purple', 'cyan', 'white' } do
      ansi[index - 1] = scheme[name]
      ansi[index + 7] = scheme['bright' .. name:sub(1, 1):upper() .. name:sub(2)]
    end
    return ansi, scheme.background, scheme.foreground
  end,
  ['xfce4-terminal'] = function(theme)
    local text = read_extra('xfce4-terminal/' .. theme .. '.theme')
    return listed_colors(text:match '\nColorPalette=([^\n]*)'), text:match '\nColorBackground=(#%x+)', text:match '\nColorForeground=(#%x+)'
  end,
  xresources = function(theme)
    local text = read_extra('xresources/' .. theme .. '.Xresources')
    return numbered_colors(text, '\n%*color(%d+): (#%x+)'), text:match '%*background: (#%x+)', text:match '%*foreground: (#%x+)'
  end,
}

local cases = {
  {
    'activates as a dark colorscheme even from a light background',
    function()
      vim.o.background = 'light'
      load()
      assert(vim.g.colors_name == 'korean-temple', 'colors_name is ' .. tostring(vim.g.colors_name))
      assert(vim.o.background == 'dark', 'background is ' .. vim.o.background)
    end,
  },
  {
    'activates the light theme from a dark background',
    function()
      load()
      load(nil, 'korean-temple-sky')
      assert(vim.g.colors_name == 'korean-temple-sky', 'colors_name is ' .. tostring(vim.g.colors_name))
      assert(vim.o.background == 'light', 'background is ' .. vim.o.background)
    end,
  },
  {
    'leaves a matching background unpinned for terminal detection',
    function()
      for name, background in pairs { ['korean-temple'] = 'dark', ['korean-temple-sky'] = 'light' } do
        vim.o.background = background
        local before = vim.api.nvim_get_option_info2('background', {}).last_set_sid
        load(nil, name)
        local after = vim.api.nvim_get_option_info2('background', {}).last_set_sid
        assert(after == before, ('%s took over background: %d -> %d'):format(name, before, after))
      end
    end,
  },
  {
    'restores the dark theme after the light theme',
    function()
      load()
      local before = hl 'Normal'
      load(nil, 'korean-temple-sky')
      load()
      assert(vim.deep_equal(hl 'Normal', before), 'Normal kept light colors')
      assert(vim.o.background == 'dark', 'background is ' .. vim.o.background)
    end,
  },
  {
    'sets selections apart from the light background',
    function()
      load(nil, 'korean-temple-sky')
      local bg = hl('Normal').bg
      for _, name in ipairs { 'Visual', 'PmenuSel' } do
        between(distance(hl(name).bg, bg), 0.07, 1, name)
      end
    end,
  },
  {
    'keeps accents legible on the light cursor line and status line',
    function()
      load(nil, 'korean-temple-sky')
      local palette = require('korean-temple.palette').get 'korean-temple-sky'
      for _, surface in ipairs { 'CursorLine', 'StatusLine' } do
        for _, name in ipairs(accents) do
          between(contrast(palette[name], hl(surface).bg), 4.5, 21, surface .. ' ' .. name)
        end
      end
    end,
  },
  {
    'paints editor surfaces in deep saturated jade',
    function()
      load()
      for _, name in ipairs { 'Normal', 'NormalFloat', 'CursorLine', 'Visual', 'PmenuSel', 'StatusLine' } do
        local hue, saturation = hue_saturation(hl(name).bg)
        between(hue, 145, 170, name .. ' hue')
        between(saturation, 0.6, 0.85, name .. ' saturation')
      end
    end,
  },
  {
    'keeps accents vivid while body text stays muted',
    function()
      load()
      local palette = require('korean-temple.palette').get()
      for _, name in ipairs(accents) do
        local _, saturation = hue_saturation(tonumber(palette[name]:sub(2), 16))
        between(saturation, 0.5, 1, name .. ' saturation')
      end
      local _, saturation = hue_saturation(hl('Normal').fg)
      between(saturation, 0, 0.35, 'Normal saturation')
    end,
  },
  {
    'keeps body text readable without glare',
    each_theme(function()
      local normal = hl 'Normal'
      between(contrast(normal.fg, normal.bg), 7, 9, 'Normal')
    end),
  },
  {
    'keeps accents legible and no louder than body text',
    each_theme(function(theme)
      local normal = hl 'Normal'
      local palette = require('korean-temple.palette').get(theme)
      local ceiling = contrast(normal.fg, normal.bg)
      for _, name in ipairs(accents) do
        between(contrast(palette[name], normal.bg), 4.5, ceiling, name)
      end
      between(contrast(hl('Comment').fg, normal.bg), 4, 5.5, 'Comment')
    end),
  },
  {
    'keeps accents distinguishable from each other',
    each_theme(function(theme)
      local palette = require('korean-temple.palette').get(theme)
      for i, a in ipairs(accents) do
        for j = i + 1, #accents do
          local b = accents[j]
          local gap = distance(palette[a], palette[b])
          assert(gap >= 0.05, ('%s/%s: %.3f'):format(a, b, gap))
        end
      end
    end),
  },
  {
    'keeps body text readable on selection, search and diff backgrounds',
    each_theme(function()
      local fg = hl('Normal').fg
      for _, name in ipairs { 'CursorLine', 'Visual', 'Search', 'IncSearch', 'PmenuSel', 'DiffAdd', 'DiffChange', 'DiffDelete', 'DiffText' } do
        local group = hl(name)
        assert(group.bg, name .. ' has no background')
        between(contrast(group.fg or fg, group.bg), 4.5, 21, name)
      end
    end),
  },
  {
    'links only to groups that exist',
    function()
      local groups
      load {
        on_highlights = function(highlights)
          groups = highlights
        end,
      }
      for name, spec in pairs(groups) do
        if spec.link then
          assert(next(hl(name)), name .. ' -> ' .. spec.link)
        end
      end
    end,
  },
  {
    'leaves the editor background to the terminal by default',
    function()
      for _, name in ipairs { 'korean-temple', 'korean-temple-sky' } do
        require('korean-temple').setup()
        vim.cmd.colorscheme(name)
        assert(hl('Normal').bg == nil, name .. ': Normal still has a background')
        assert(hl('NormalFloat').bg, name .. ': NormalFloat lost its background')
      end
    end,
  },
  {
    'gives nvim-notify a background to blend with by default',
    function()
      for name, bg in pairs { ['korean-temple'] = 0x052c21, ['korean-temple-sky'] = 0xe4ecf8 } do
        require('korean-temple').setup()
        vim.cmd.colorscheme(name)
        assert(hl('NotifyBackground').bg == bg, name .. ': NotifyBackground has no theme background')
      end
    end,
  },
  {
    'paints the editor background when transparent is off',
    function()
      load { transparent = false }
      assert(hl('Normal').bg == 0x052c21, 'Normal has no jade background')
    end,
  },
  {
    'keeps the default look when no style is set',
    function()
      load()
      assert(hl('Comment').italic, 'Comment lost its italics')
      for _, name in ipairs { 'Keyword', 'Function', 'Identifier' } do
        assert(not hl(name).italic and not hl(name).bold, name .. ' gained a style')
      end
      assert(hl('NormalFloat').bg == 0x073527, 'NormalFloat background changed')
      assert(hl('NeoTreeNormal').bg == 0x042017, 'NeoTreeNormal background changed')
    end,
  },
  {
    'replaces the default comment style',
    function()
      for _, comments in ipairs { {}, { italic = false }, { bold = true } } do
        load { styles = { comments = comments } }
        for _, name in ipairs { 'Comment', 'LspInlayHint', 'CopilotSuggestion', 'BlinkCmpGhostText', 'GitSignsCurrentLineBlame', 'Blamer' } do
          assert(not hl(name).italic, name .. ' is still italic')
          assert((hl(name).bold or false) == (comments.bold or false), name .. ' ignores bold')
          assert(hl(name).fg == 0x7e958c, name .. ' lost its color')
        end
      end
    end,
  },
  {
    'styles keywords, functions and variables separately',
    function()
      local targets = {
        keywords = { 'Statement', 'Keyword', '@keyword.import', '@keyword.operator' },
        functions = { 'Function', '@function.builtin' },
        variables = { 'Identifier', '@variable', '@variable.builtin', '@variable.parameter' },
      }
      for style in pairs(targets) do
        load { styles = { [style] = { bold = true } } }
        for other, names in pairs(targets) do
          for _, name in ipairs(names) do
            assert((hl(name).bold or false) == (style == other), ('%s with styles.%s'):format(name, style))
          end
        end
        assert(hl('Comment').italic, 'styles.' .. style .. ' reset the comment style')
      end
    end,
  },
  {
    'leaves floats and sidebars to the terminal when asked',
    function()
      load { styles = { floats = 'transparent' } }
      for _, name in ipairs { 'NormalFloat', 'FloatBorder', 'FloatTitle', 'Pmenu' } do
        assert(hl(name).bg == nil, name .. ' still has a background')
      end
      for _, name in ipairs { 'TelescopeNormal', 'TelescopeBorder', 'FzfLuaNormal', 'FzfLuaBorder' } do
        assert(hl(name).fg and hl(name).bg == nil, name .. ' does not follow the floats')
      end
      assert(hl('PmenuSel').bg, 'PmenuSel lost its background')
      assert(hl('NeoTreeNormal').bg, 'floats changed the sidebar')

      load { styles = { sidebars = 'transparent' } }
      for _, name in ipairs { 'NeoTreeNormal', 'NeoTreeNormalNC', 'NvimTreeNormal', 'NvimTreeNormalNC' } do
        assert(hl(name).fg and hl(name).bg == nil, name .. ' does not follow the sidebars')
      end
      assert(hl('NormalFloat').bg, 'sidebars changed the floats')
    end,
  },
  {
    'keeps plugin text readable on its own background',
    each_theme(function()
      local groups = {
        'BufferLineIndicatorSelected',
        'BufferLineTabSelected',
        'FzfLuaBufFlagAlt',
        'FzfLuaBufFlagCur',
        'FzfLuaBufNr',
        'FzfLuaHeaderBind',
        'FzfLuaHeaderText',
        'FzfLuaLivePrompt',
        'FzfLuaLiveSym',
        'FzfLuaPathColNr',
        'FzfLuaPathLineNr',
        'FzfLuaTabMarker',
        'FzfLuaTabTitle',
        'MasonHeader',
        'MasonHeaderSecondary',
        'MasonHighlight',
        'MasonHighlightBlock',
        'MasonHighlightBlockBold',
        'MasonHighlightBlockBoldSecondary',
        'MasonHighlightBlockSecondary',
        'MasonHighlightSecondary',
        'MasonMuted',
        'MasonMutedBlock',
        'MasonMutedBlockBold',
        'MiniJump2dSpot',
        'MiniJump2dSpotAhead',
        'MiniStatuslineModeCommand',
        'MiniStatuslineModeInsert',
        'MiniStatuslineModeNormal',
        'MiniStatuslineModeOther',
        'MiniStatuslineModeReplace',
        'MiniStatuslineModeVisual',
        'NeogitActiveItem',
        'NeogitChangeAdded',
        'NeogitChangeCopied',
        'NeogitChangeDeleted',
        'NeogitChangeModified',
        'NeogitChangeNewFile',
        'NeogitChangeRenamed',
        'NeogitChangeUnmerged',
        'NeogitChangeUpdated',
        'NeogitCommitViewHeader',
        'NeogitDiffAdd',
        'NeogitDiffAddCursor',
        'NeogitDiffAddHighlight',
        'NeogitDiffAddInline',
        'NeogitDiffContext',
        'NeogitDiffContextCursor',
        'NeogitDiffContextHighlight',
        'NeogitDiffDelete',
        'NeogitDiffDeleteCursor',
        'NeogitDiffDeleteHighlight',
        'NeogitDiffDeleteInline',
        'NeogitDiffHeader',
        'NeogitDiffHeaderHighlight',
        'NeogitFloatHeader',
        'NeogitFloatHeaderHighlight',
        'NeogitGraphBoldGray',
        'NeogitGraphBoldWhite',
        'NeogitHunkHeader',
        'NeogitHunkHeaderCursor',
        'NeogitHunkHeaderHighlight',
        'NeogitHunkMergeHeader',
        'NeogitHunkMergeHeaderCursor',
        'NeogitHunkMergeHeaderHighlight',
        'NeogitSectionHeader',
        'NotifyDEBUGTitle',
        'NotifyERRORTitle',
        'NotifyINFOTitle',
        'NotifyTRACETitle',
        'NotifyWARNTitle',
        'NvimTreeFolderArrowClosed',
        'NvimTreeFolderArrowOpen',
        'NvimTreeFolderIcon',
        'NvimTreeWindowPicker',
      }
      local bg = hl('Normal').bg
      for _, name in ipairs(groups) do
        local group = hl(name)
        assert(group.fg, name .. ' has no color')
        between(contrast(group.fg, group.bg or bg), 4, 21, name)
      end
      for level = 1, 6 do
        local name = ('RenderMarkdownH%dBg'):format(level)
        assert(hl(name).bg, name .. ' has no background')
        between(contrast(hl('Title').fg, hl(name).bg), 4, 21, name)
      end
    end),
  },
  {
    'gives rainbow delimiters seven different colors',
    each_theme(function()
      local seen = {}
      for _, color in ipairs { 'Red', 'Orange', 'Yellow', 'Green', 'Cyan', 'Blue', 'Violet' } do
        local fg = hl('RainbowDelimiter' .. color).fg
        assert(fg, color .. ' has no color')
        assert(not seen[fg], color .. ' repeats ' .. tostring(seen[fg]))
        seen[fg] = color
      end
    end),
  },
  {
    'colors completion kinds the same in blink.cmp and nvim-cmp',
    each_theme(function()
      for _, kind in ipairs { 'Function', 'Class', 'Keyword', 'Field', 'Constant', 'Module', 'Snippet', 'Text' } do
        local blink, cmp = hl('BlinkCmpKind' .. kind), hl('CmpItemKind' .. kind)
        assert(blink.fg, kind .. ' has no color')
        assert(blink.fg == cmp.fg, kind .. ' differs')
      end
      assert(hl('CmpItemKindFunction').fg == hl('Function').fg, 'Function kind does not match functions in code')
      assert(hl('CmpItemKindField').fg == hl('@property').fg, 'Field kind does not match properties in code')
    end),
  },
  {
    'leaves terminal colors alone when terminal_colors is off',
    function()
      vim.g.terminal_color_1 = '#123456'
      load { terminal_colors = false }
      assert(vim.g.terminal_color_1 == '#123456', 'terminal_color_1 is ' .. tostring(vim.g.terminal_color_1))
      load()
      assert(vim.g.terminal_color_1 == '#d97356', 'terminal_color_1 is ' .. tostring(vim.g.terminal_color_1))
    end,
  },
  {
    'applies overrides and forgets them on the next setup',
    function()
      load {
        on_colors = function(colors)
          colors.fg = '#123456'
        end,
        on_highlights = function(highlights, colors)
          highlights.Comment = { fg = colors.fg }
        end,
      }
      assert(hl('Normal').fg == 0x123456, 'on_colors ignored')
      assert(hl('Comment').fg == 0x123456, 'on_highlights ignored')
      load()
      assert(hl('Normal').fg ~= 0x123456, 'on_colors leaked')
      assert(hl('Comment').fg ~= 0x123456, 'on_highlights leaked')
    end,
  },
  {
    'clears groups left by the previous colorscheme',
    function()
      vim.api.nvim_set_hl(0, 'PreviousThemeOnly', { fg = '#ff00ff' })
      load()
      assert(next(hl 'PreviousThemeOnly') == nil, 'stale group survived')
    end,
  },
  {
    'gives every terminal the same colors as the Neovim terminal',
    each_theme(function(theme)
      local palette = require('korean-temple.palette').get(theme)
      for terminal, parse in pairs(terminals) do
        local ansi, background, foreground = parse(theme)
        assert(background == palette.bg, terminal .. ' background differs')
        assert(foreground == palette.fg, terminal .. ' foreground differs')
        for index = 0, 15 do
          local expected = vim.g['terminal_color_' .. index]
          assert(expected and ansi[index] == expected, ('%s color %d: %s ~= %s'):format(terminal, index, ansi[index], expected))
        end
      end
    end),
  },
  {
    'keeps the extras up to date with the palette',
    function()
      local result = vim.system({ vim.v.progpath, '-l', root .. '/scripts/extras.lua', '--check' }, { text = true }):wait()
      assert(result.code == 0, vim.trim(result.stdout .. result.stderr):gsub('\n', ' '))
    end,
  },
  {
    'uses only palette colors in every extra',
    each_theme(function(theme)
      local allowed = {}
      for _, color in pairs(require('korean-temple.palette').get(theme)) do
        allowed[color] = true
        allowed[('%d %d %d'):format(tonumber(color:sub(2, 3), 16), tonumber(color:sub(4, 5), 16), tonumber(color:sub(6, 7), 16))] = true
      end
      local tools = 0
      for tool in vim.fs.dir(root .. '/extras') do
        local path = vim.fn.glob(root .. '/extras/' .. tool .. '/' .. theme .. '{,.*}', true, true)[1]
        assert(path, tool .. ' has no ' .. theme)
        local text = table.concat(vim.fn.readfile(path), '\n')
        for color in text:gmatch '#%x%x%x%x%x%x' do
          assert(allowed[color], ('%s uses %s'):format(tool, color))
        end
        if tool == 'zellij' then
          for color in text:gmatch ' (%d+ %d+ %d+)\n' do
            assert(allowed[color], ('%s uses %s'):format(tool, color))
          end
        end
        assert(not text:find('${', 1, true), tool .. ' has an unfilled placeholder')
        tools = tools + 1
      end
      assert(tools > 30, 'only ' .. tools .. ' tools')
    end),
  },
  {
    'gives delta the editor diff colors through git config',
    each_theme(function(theme)
      local function get(key)
        local file = root .. '/extras/delta/' .. theme .. '.gitconfig'
        local result = vim.system({ 'git', 'config', '--file', file, '--get', ('delta.%s.%s'):format(theme, key) }, { text = true }):wait()
        return vim.trim(result.stdout)
      end
      assert(get(vim.o.background) == 'true', 'not marked as ' .. vim.o.background)
      assert(get 'syntax-theme' == theme, 'syntax-theme is ' .. get 'syntax-theme')
      for key, group in pairs { ['minus-style'] = 'DiffDelete', ['plus-style'] = 'DiffAdd' } do
        local expected = ('syntax #%06x'):format(hl(group).bg)
        assert(get(key) == expected, ('%s: %s ~= %s'):format(key, get(key), expected))
      end
    end),
  },
  {
    'keeps fzf rows readable on their backgrounds',
    each_theme(function(theme)
      local colors = {}
      for key, color in read_extra('fzf/' .. theme .. '.sh'):gmatch '([%w+-]+):(#%x+)' do
        colors[key] = color
      end
      for _, pair in ipairs { { 'fg', 'bg' }, { 'hl', 'bg' }, { 'fg+', 'bg+' }, { 'hl+', 'bg+' }, { 'pointer', 'bg+' }, { 'query', 'bg' }, { 'prompt', 'bg' } } do
        local fg, bg = colors[pair[1]], colors[pair[2]]
        assert(fg and bg, pair[1] .. ' or ' .. pair[2] .. ' is missing')
        between(contrast(fg, bg), 4.5, 21, pair[1])
      end
    end),
  },
  {
    'provides an omp theme built only from the shared palette',
    each_theme(function(theme_name)
      local palette = require('korean-temple.palette').get(theme_name)
      local theme = vim.json.decode(read_extra('omp/' .. theme_name .. '.json'))
      assert(theme.name == theme_name, 'name is ' .. tostring(theme.name))
      for name, color in pairs(theme.vars) do
        assert(palette[name] == color, ('%s: %s ~= %s'):format(name, color, tostring(palette[name])))
      end
      for token, name in pairs(theme.colors) do
        assert(theme.vars[name], token .. ' -> ' .. name)
      end
      for index = 0, 15 do
        assert(theme.terminal.ansi[index + 1] == vim.g['terminal_color_' .. index], 'ansi ' .. index .. ' differs')
      end
      local function color(token)
        return theme.vars[theme.colors[token]]
      end
      for _, token in ipairs { 'selectedBg', 'userMessageBg', 'customMessageBg', 'toolPendingBg', 'toolSuccessBg', 'toolErrorBg', 'statusLineBg' } do
        between(contrast(color 'text', color(token)), 4.5, 21, token)
      end
      between(contrast(color 'toolDiffAdded', color 'toolSuccessBg'), 4, 21, 'toolDiffAdded')
      between(contrast(color 'toolDiffRemoved', color 'toolSuccessBg'), 3.5, 21, 'toolDiffRemoved')
    end),
  },
  {
    'provides a lualine theme with readable mode sections',
    each_theme(function(theme_name)
      local theme = require('lualine.themes.' .. theme_name)
      for _, mode in ipairs { 'normal', 'insert', 'visual', 'replace', 'command', 'terminal' } do
        local section = theme[mode].a
        between(contrast(section.fg, section.bg), 4.5, 21, mode)
      end
    end),
  },
}

local failed = 0
for _, case in ipairs(cases) do
  local ok, err = pcall(case[2])
  if ok then
    print('ok   ' .. case[1])
  else
    failed = failed + 1
    print('FAIL ' .. case[1] .. '\n     ' .. tostring(err):gsub('\n.*', ''))
  end
end
print(('%d passed, %d failed'):format(#cases - failed, failed))
os.exit(failed == 0 and 0 or 1)
