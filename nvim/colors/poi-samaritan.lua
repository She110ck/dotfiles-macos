local colors = {
  bg = "#0a0a0a",
  bg_alt = "#1c1c1c",
  bg_float = "#111111",
  border = "#2a2a2a",
  fg = "#f1f1f1",
  fg_dim = "#8f8f8f",
  white = "#ffffff",
  red = "#ff1f2d",
  red_bright = "#ff4a55",
  green_bright = "#a4d9a4",
  yellow_bright = "#f0dc75",
  blue_bright = "#8fb5e8",
  magenta_bright = "#e26b97",
  cyan = "#8fcfdc",
  cyan_bright = "#b7edf4",
}

vim.cmd("highlight clear")
vim.g.colors_name = "poi-samaritan"
vim.o.termguicolors = true

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

hi("Normal", { fg = colors.fg, bg = "NONE" })
hi("NormalNC", { fg = colors.fg, bg = "NONE" })
hi("NormalFloat", { fg = colors.fg, bg = "NONE" })
hi("FloatBorder", { fg = colors.red, bg = "NONE" })
hi("Pmenu", { fg = colors.fg, bg = colors.bg_alt })
hi("PmenuSel", { fg = colors.white, bg = "#7a1018", bold = true })
hi("Cursor", { fg = colors.white, bg = colors.red })
hi("CursorLine", { bg = colors.bg_alt })
hi("CursorLineNr", { fg = colors.red, bold = true })
hi("LineNr", { fg = colors.fg_dim })
hi("SignColumn", { fg = colors.fg_dim, bg = "NONE" })
hi("EndOfBuffer", { fg = colors.bg_alt, bg = "NONE" })
hi("Visual", { fg = colors.white, bg = "#7a1018" })
hi("Search", { fg = colors.white, bg = "#7a1018" })
hi("IncSearch", { fg = colors.white, bg = colors.red })
hi("StatusLine", { fg = colors.bg, bg = colors.white, bold = true })
hi("StatusLineNC", { fg = colors.fg_dim, bg = colors.bg_alt })
hi("WinSeparator", { fg = colors.border })
hi("TabLine", { fg = colors.fg_dim, bg = colors.bg_alt })
hi("TabLineSel", { fg = colors.bg, bg = colors.white, bold = true })
hi("TabLineFill", { bg = colors.bg })

hi("Comment", { fg = colors.fg_dim, italic = true })
hi("Constant", { fg = colors.cyan_bright })
hi("String", { fg = colors.green_bright })
hi("Number", { fg = colors.yellow_bright })
hi("Boolean", { fg = colors.red, bold = true })
hi("Identifier", { fg = colors.blue_bright })
hi("Function", { fg = colors.red, bold = true })
hi("Statement", { fg = colors.magenta_bright })
hi("Operator", { fg = colors.cyan_bright })
hi("Keyword", { fg = colors.red, bold = true })
hi("PreProc", { fg = colors.cyan })
hi("Type", { fg = colors.blue_bright })
hi("Special", { fg = colors.cyan_bright })
hi("Delimiter", { fg = colors.fg_dim })
hi("Error", { fg = colors.red_bright, bold = true })
hi("Todo", { fg = colors.white, bg = "#7a1018", bold = true })

hi("DiagnosticError", { fg = colors.red_bright })
hi("DiagnosticWarn", { fg = colors.yellow_bright })
hi("DiagnosticInfo", { fg = colors.cyan_bright })
hi("DiagnosticHint", { fg = colors.green_bright })
hi("DiffAdd", { fg = colors.green_bright, bg = "#102010" })
hi("DiffChange", { fg = colors.yellow_bright, bg = "#211d0e" })
hi("DiffDelete", { fg = colors.red_bright, bg = "#26070a" })
hi("DiffText", { fg = colors.white, bg = "#7a1018" })
hi("GitSignsAdd", { fg = colors.green_bright })
hi("GitSignsChange", { fg = colors.yellow_bright })
hi("GitSignsDelete", { fg = colors.red_bright })

hi("@variable", { fg = colors.fg })
hi("@function", { fg = colors.red, bold = true })
hi("@keyword", { fg = colors.red, bold = true })
hi("@string", { fg = colors.green_bright })
hi("@type", { fg = colors.blue_bright })
hi("@property", { fg = colors.cyan_bright })
hi("@punctuation", { fg = colors.fg_dim })
hi("@comment", { fg = colors.fg_dim, italic = true })
