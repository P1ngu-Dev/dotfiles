local C = require("caelestia")
local p = C.palette()

local colors = {
  bg = p.surfaceContainerLow or "#131313",
  fg = p.onBackground or "#e5e5e5",
  yellow = p.yellow or p.tertiary or "#eeeeee",
  cyan = p.term2 or "#88d8e7",
  darkcyan = p.term6 or "#b5cce6",
  green = p.success or "#B5CCBA",
  orange = p.term3 or "#ece4e6",
  violet = p.term5 or "#afa4d0",
  magenta = p.term1 or "#a27fe1",
  blue = p.term4 or "#a3aabe",
  red = p.error or "#d78890",
  primary = p.primary or "#c6c6c6",
  secondary = p.secondary or "#9e9e9e",
  surface = p.surface or "#0e0e0e",
  surface_container = p.surfaceContainer or "#191919",
  surface_container_high = p.surfaceContainerHigh or "#1f1f1f",
  on_surface_variant = p.onSurfaceVariant or "#ababab",
  outline_variant = p.outlineVariant or "#474747",
  on_primary = p.onPrimary or "#404040",
  primary_container = p.primaryContainer or "#474747",
  success_container = p.successContainer or "#374B3E",
  error_container = p.errorContainer or "#71333c",
}

local theme = {
  normal = {
    a = { bg = colors.primary, fg = colors.on_primary, gui = "bold" },
    b = { bg = colors.surface_container, fg = colors.primary },
    c = { bg = colors.bg, fg = colors.fg },
  },
  insert = {
    a = { bg = colors.cyan, fg = colors.surface, gui = "bold" },
    b = { bg = colors.surface_container, fg = colors.cyan },
    c = { bg = colors.bg, fg = colors.fg },
  },
  visual = {
    a = { bg = colors.violet, fg = colors.surface, gui = "bold" },
    b = { bg = colors.surface_container, fg = colors.violet },
    c = { bg = colors.bg, fg = colors.fg },
  },
  replace = {
    a = { bg = colors.red, fg = colors.surface, gui = "bold" },
    b = { bg = colors.surface_container, fg = colors.red },
    c = { bg = colors.bg, fg = colors.fg },
  },
  command = {
    a = { bg = colors.blue, fg = colors.surface, gui = "bold" },
    b = { bg = colors.surface_container, fg = colors.blue },
    c = { bg = colors.bg, fg = colors.fg },
  },
  inactive = {
    a = { bg = colors.surface_container, fg = colors.on_surface_variant },
    b = { bg = colors.bg, fg = colors.on_surface_variant },
    c = { bg = colors.bg, fg = colors.on_surface_variant },
  },
}

local function filetype_icon()
  local icon, icon_hl = nil, nil
  local ok, devicons = pcall(require, "nvim-web-devicons")
  if ok then
    local buf = vim.api.nvim_get_current_buf()
    icon, icon_hl = devicons.get_icon_by_filetype(vim.bo[buf].filetype)
  end
  if icon and icon_hl then
    local _, hl_data = pcall(vim.api.nvim_get_hl, 0, { name = icon_hl })
    if hl_data and hl_data.fg then
      local hex = string.format("#%06x", hl_data.fg)
      return icon .. " ", { fg = hex }
    end
  end
  return "", {}
end

theme.normal.x = theme.normal.c
theme.insert.x = theme.insert.c
theme.visual.x = theme.visual.c
theme.replace.x = theme.replace.c
theme.command.x = theme.command.c
theme.inactive.x = theme.inactive.c

return {
  options = {
    theme = theme,
    section_separators = { left = " ", right = " " },
    component_separators = { left = " ", right = " " },
    globalstatus = true,
    refresh = { statusline = 1000, tabline = 1000, winbar = 1000 },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = {
      { "diagnostics", sources = { "nvim_diagnostic" } },
      { "filename", path = 1, symbols = { modified = " *", readonly = " -", unnamed = "" } },
    },
    lualine_x = {
      filetype_icon,
      "encoding",
      "fileformat",
      "filetype",
    },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
}