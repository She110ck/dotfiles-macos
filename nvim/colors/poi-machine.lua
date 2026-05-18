local colors = {
  bg = "#070b0f",
  bg_alt = "#151b22",
  bg_float = "#0d131a",
  border = "#1a2028",
  fg = "#d8dee9",
  fg_dim = "#7d8790",
  red = "#ff3b30",
  red_bright = "#ff5a50",
  green_bright = "#64e891",
  yellow = "#ffd84a",
  yellow_bright = "#ffe873",
  blue_bright = "#73c9fc",
  magenta_bright = "#ff7cab",
  cyan = "#1e8fff",
  cyan_bright = "#4db6ff",
}

vim.cmd("highlight clear")
vim.g.colors_name = "poi-machine"
vim.o.termguicolors = true

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

hi("Normal", { fg = colors.fg, bg = "NONE" })
hi("NormalNC", { fg = colors.fg, bg = "NONE" })
hi("NormalFloat", { fg = colors.fg, bg = "NONE" })
hi("FloatBorder", { fg = colors.yellow, bg = "NONE" })
hi("Pmenu", { fg = colors.fg, bg = colors.bg_alt })
hi("PmenuSel", { fg = colors.bg, bg = colors.yellow, bold = true })
hi("Cursor", { fg = colors.bg, bg = colors.yellow })
hi("CursorLine", { bg = colors.bg_alt })
hi("CursorLineNr", { fg = colors.yellow, bold = true })
hi("LineNr", { fg = colors.fg_dim })
hi("SignColumn", { fg = colors.fg_dim, bg = "NONE" })
hi("EndOfBuffer", { fg = colors.bg_alt, bg = "NONE" })
hi("Visual", { fg = colors.bg, bg = colors.yellow })
hi("Search", { fg = colors.bg, bg = colors.yellow_bright })
hi("IncSearch", { fg = colors.bg, bg = colors.cyan_bright })
hi("StatusLine", { fg = colors.bg, bg = colors.yellow, bold = true })
hi("StatusLineNC", { fg = colors.fg_dim, bg = colors.bg_alt })
hi("WinSeparator", { fg = colors.border })
hi("TabLine", { fg = colors.fg_dim, bg = colors.bg_alt })
hi("TabLineSel", { fg = colors.bg, bg = colors.yellow, bold = true })
hi("TabLineFill", { bg = colors.bg })

hi("Comment", { fg = colors.fg_dim, italic = true })
hi("Constant", { fg = colors.cyan_bright })
hi("String", { fg = colors.green_bright })
hi("Number", { fg = colors.yellow_bright })
hi("Boolean", { fg = colors.yellow, bold = true })
hi("Identifier", { fg = colors.blue_bright })
hi("Function", { fg = colors.yellow, bold = true })
hi("Statement", { fg = colors.magenta_bright })
hi("Operator", { fg = colors.cyan_bright })
hi("Keyword", { fg = colors.yellow, bold = true })
hi("PreProc", { fg = colors.cyan })
hi("Type", { fg = colors.blue_bright })
hi("Special", { fg = colors.cyan_bright })
hi("Delimiter", { fg = colors.fg_dim })
hi("Error", { fg = colors.red_bright, bold = true })
hi("Todo", { fg = colors.bg, bg = colors.yellow, bold = true })

hi("DiagnosticError", { fg = colors.red_bright })
hi("DiagnosticWarn", { fg = colors.yellow })
hi("DiagnosticInfo", { fg = colors.cyan_bright })
hi("DiagnosticHint", { fg = colors.green_bright })
hi("DiffAdd", { fg = colors.green_bright, bg = "#0d2117" })
hi("DiffChange", { fg = colors.yellow, bg = "#221e0b" })
hi("DiffDelete", { fg = colors.red_bright, bg = "#250c0a" })
hi("DiffText", { fg = colors.bg, bg = colors.yellow })
hi("GitSignsAdd", { fg = colors.green_bright })
hi("GitSignsChange", { fg = colors.yellow })
hi("GitSignsDelete", { fg = colors.red_bright })

hi("@variable", { fg = colors.fg })
hi("@function", { fg = colors.yellow, bold = true })
hi("@keyword", { fg = colors.yellow, bold = true })
hi("@string", { fg = colors.green_bright })
hi("@type", { fg = colors.blue_bright })
hi("@property", { fg = colors.cyan_bright })
hi("@punctuation", { fg = colors.fg_dim })
hi("@comment", { fg = colors.fg_dim, italic = true })
