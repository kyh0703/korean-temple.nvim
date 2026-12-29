local M = {}

local function styled(fg, style)
  return vim.tbl_extend('force', { fg = fg }, style)
end

local function editor(c, options)
  local bg = not options.transparent and c.bg or nil
  local bg_float = options.styles.floats ~= 'transparent' and c.bg_float or nil
  return {
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg },
    NormalFloat = { fg = c.fg, bg = bg_float },
    FloatBorder = { fg = c.border, bg = bg_float },
    FloatTitle = { fg = c.yellow, bg = bg_float, bold = true },
    Cursor = { fg = c.bg, bg = c.fg },
    CursorLine = { bg = c.bg_line },
    CursorColumn = { bg = c.bg_line },
    ColorColumn = { bg = c.bg_line },
    LineNr = { fg = c.gutter },
    CursorLineNr = { fg = c.orange, bold = true },
    SignColumn = { fg = c.gutter },
    FoldColumn = { fg = c.gutter },
    Folded = { fg = c.fg_dim, bg = c.bg_line },
    WinSeparator = { fg = c.border },
    EndOfBuffer = { fg = c.gutter },
    NonText = { fg = c.gutter },
    Whitespace = { fg = c.border },
    SpecialKey = { fg = c.gutter },
    Conceal = { fg = c.comment },
    Directory = { fg = c.blue },
    Title = { fg = c.red, bold = true },
    Visual = { bg = c.bg_visual },
    Search = { fg = c.bg, bg = c.yellow },
    IncSearch = { fg = c.bg, bg = c.orange },
    CurSearch = { link = 'IncSearch' },
    Substitute = { fg = c.bg, bg = c.red },
    MatchParen = { fg = c.cyan, bg = c.bg_visual, bold = true },
    Pmenu = { fg = c.fg, bg = bg_float },
    PmenuSel = { bg = c.bg_select, bold = true },
    PmenuMatch = { fg = c.orange, bold = true },
    PmenuMatchSel = { fg = c.orange, bold = true },
    PmenuSbar = { bg = c.bg_line },
    PmenuThumb = { bg = c.border },
    WildMenu = { link = 'PmenuSel' },
    QuickFixLine = { bg = c.bg_select },
    StatusLine = { fg = c.fg_dim, bg = c.bg_dark },
    StatusLineNC = { fg = c.comment, bg = c.bg_dark },
    WinBar = { fg = c.fg_dim, bg = bg },
    WinBarNC = { fg = c.comment, bg = bg },
    TabLine = { fg = c.comment, bg = c.bg_dark },
    TabLineFill = { bg = c.bg_dark },
    TabLineSel = { fg = c.yellow, bg = c.bg, bold = true },
    MsgArea = { fg = c.fg_dim },
    ModeMsg = { fg = c.yellow },
    MoreMsg = { fg = c.cyan },
    Question = { fg = c.cyan },
    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.orange },
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.blue, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.violet, undercurl = true },
    DiffAdd = { bg = c.diff_add },
    DiffChange = { bg = c.diff_change },
    DiffDelete = { bg = c.diff_delete },
    DiffText = { bg = c.diff_text, bold = true },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },
  }
end

local function syntax(c, styles)
  return {
    Comment = styled(c.comment, styles.comments),
    Constant = { fg = c.orange },
    String = { fg = c.green },
    Character = { fg = c.green },
    Identifier = styled(c.fg, styles.variables),
    Function = styled(c.blue, styles.functions),
    Statement = styled(c.red, styles.keywords),
    Keyword = styled(c.red, styles.keywords),
    Operator = { fg = c.fg_dim },
    Delimiter = { fg = c.fg_dim },
    PreProc = { fg = c.magenta },
    Type = { fg = c.yellow },
    Special = { fg = c.cyan },
    Underlined = { fg = c.blue, underline = true },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.yellow, bold = true },

    ['@variable'] = styled(c.fg, styles.variables),
    ['@variable.builtin'] = styled(c.violet, styles.variables),
    ['@variable.parameter'] = styled(c.fg, styles.variables),
    ['@variable.member'] = { fg = c.cyan },
    ['@property'] = { fg = c.cyan },
    ['@constant'] = { link = 'Constant' },
    ['@constant.builtin'] = { fg = c.violet },
    ['@module'] = { fg = c.yellow },
    ['@string.escape'] = { fg = c.orange },
    ['@string.regexp'] = { fg = c.orange },
    ['@string.special.url'] = { link = 'Underlined' },
    ['@function.builtin'] = { link = 'Function' },
    ['@constructor'] = { fg = c.yellow },
    ['@constructor.lua'] = { fg = c.fg_dim },
    ['@keyword.import'] = styled(c.magenta, styles.keywords),
    ['@keyword.operator'] = styled(c.red, styles.keywords),
    ['@type.builtin'] = { link = 'Type' },
    ['@attribute'] = { fg = c.magenta },
    ['@punctuation'] = { link = 'Delimiter' },
    ['@punctuation.special'] = { fg = c.orange },
    ['@tag'] = { fg = c.red },
    ['@tag.builtin'] = { fg = c.red },
    ['@tag.attribute'] = { fg = c.yellow },
    ['@tag.delimiter'] = { fg = c.fg_dim },
    ['@markup.heading'] = { link = 'Title' },
    ['@markup.strong'] = { bold = true },
    ['@markup.italic'] = { italic = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.quote'] = { fg = c.fg_dim, italic = true },
    ['@markup.link'] = { link = 'Underlined' },
    ['@markup.raw'] = { fg = c.green },
    ['@markup.list'] = { fg = c.orange },
    ['@diff.plus'] = { link = 'Added' },
    ['@diff.delta'] = { link = 'Changed' },
    ['@diff.minus'] = { link = 'Removed' },

    ['@lsp.type.variable'] = {},
    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
    ['@lsp.type.property'] = { link = '@property' },
    ['@lsp.type.namespace'] = { link = '@module' },
    ['@lsp.type.enumMember'] = { link = '@constant' },
    ['@lsp.type.interface'] = { link = 'Type' },
    ['@lsp.type.decorator'] = { link = '@attribute' },
    ['@lsp.type.selfKeyword'] = { link = '@variable.builtin' },
  }
end

local function diagnostics(c, styles)
  local groups = {
    DiagnosticUnnecessary = { fg = c.comment },
    DiagnosticDeprecated = { sp = c.fg_dim, strikethrough = true },
    LspReferenceText = { bg = c.bg_visual },
    LspReferenceRead = { bg = c.bg_visual },
    LspReferenceWrite = { bg = c.bg_visual, bold = true },
    LspSignatureActiveParameter = { fg = c.orange, bold = true },
    LspInlayHint = styled(c.comment, styles.comments),
    LspCodeLens = { fg = c.comment },
  }
  for name, color in pairs { Error = c.red, Warn = c.orange, Info = c.blue, Hint = c.cyan, Ok = c.green } do
    groups['Diagnostic' .. name] = { fg = color }
    groups['DiagnosticUnderline' .. name] = { sp = color, undercurl = true }
  end
  return groups
end

local function plugins(c, styles)
  local bg_sidebar = styles.sidebars ~= 'transparent' and c.bg_dark or nil
  return {
    BlinkCmpMenu = { link = 'Pmenu' },
    BlinkCmpMenuBorder = { link = 'FloatBorder' },
    BlinkCmpMenuSelection = { link = 'PmenuSel' },
    BlinkCmpLabelMatch = { link = 'PmenuMatch' },
    BlinkCmpGhostText = styled(c.comment, styles.comments),
    CopilotSuggestion = styled(c.comment, styles.comments),
    FlashLabel = { fg = c.bg, bg = c.orange, bold = true },
    FlashMatch = { bg = c.bg_select },
    FlashBackdrop = { fg = c.comment },
    GitSignsAdd = { link = 'Added' },
    GitSignsChange = { link = 'Changed' },
    GitSignsDelete = { link = 'Removed' },
    GitSignsCurrentLineBlame = styled(c.comment, styles.comments),
    Blamer = styled(c.comment, styles.comments),
    IblIndent = { fg = c.bg_visual },
    IblScope = { fg = c.border },
    IndentLine = { fg = c.bg_visual },
    IndentLineCurrent = { fg = c.border },
    NeoTreeNormal = { fg = c.fg, bg = bg_sidebar },
    NeoTreeNormalNC = { fg = c.fg, bg = bg_sidebar },
    NeoTreeRootName = { fg = c.red, bold = true },
    NeoTreeGitAdded = { link = 'Added' },
    NeoTreeGitModified = { link = 'Changed' },
    NeoTreeGitDeleted = { link = 'Removed' },
    NeoTreeGitUntracked = { fg = c.orange },
    NoiceCmdlinePopupBorder = { fg = c.border },
    NoiceCmdlineIcon = { fg = c.yellow },
    NotifyBackground = { bg = c.bg },
    SnacksIndent = { fg = c.bg_visual },
    SnacksIndentScope = { fg = c.border },
    SnacksPickerMatch = { link = 'PmenuMatch' },
    SnacksPickerDir = { fg = c.comment },
    SnacksDashboardHeader = { fg = c.red },
    SnacksDashboardIcon = { fg = c.cyan },
    SnacksDashboardKey = { fg = c.orange },
    SnacksDashboardDesc = { fg = c.fg },
    WhichKey = { fg = c.orange },
    WhichKeyGroup = { fg = c.blue },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.comment },
  }
end

function M.get(colors, options)
  local styles = options.styles
  return vim.tbl_extend('error', editor(colors, options), syntax(colors, styles), diagnostics(colors, styles), plugins(colors, styles))
end

return M
