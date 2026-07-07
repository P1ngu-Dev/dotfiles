local M = {}

M.scheme_file = vim.fn.expand("~/.local/state/caelestia/scheme.json")

local fallback = {
  background = "0e0e0e",
  onBackground = "e5e5e5",
  surface = "0e0e0e",
  surfaceDim = "0e0e0e",
  surfaceBright = "2c2c2c",
  surfaceContainerLowest = "000000",
  surfaceContainerLow = "131313",
  surfaceContainer = "191919",
  surfaceContainerHigh = "1f1f1f",
  surfaceContainerHighest = "252525",
  onSurface = "e5e5e5",
  surfaceVariant = "252525",
  onSurfaceVariant = "ababab",
  outline = "757575",
  outlineVariant = "474747",
  inverseSurface = "f9f9f9",
  inverseOnSurface = "555555",
  primary = "c6c6c6",
  primaryDim = "b8b8b8",
  onPrimary = "404040",
  primaryContainer = "474747",
  onPrimaryContainer = "d0d0d0",
  secondary = "9e9e9e",
  onSecondary = "202020",
  secondaryContainer = "3b3b3b",
  onSecondaryContainer = "bfbfbf",
  tertiary = "eeeeee",
  onTertiary = "57585d",
  tertiaryContainer = "dfdfe5",
  onTertiaryContainer = "4f5054",
  error = "d78890",
  onError = "3f0f17",
  errorContainer = "71333c",
  onErrorContainer = "e8a2a9",
  success = "B5CCBA",
  successContainer = "374B3E",
  term0 = "343434",
  term1 = "a27fe1",
  term2 = "88d8e7",
  term3 = "ece4e6",
  term4 = "a3aabe",
  term5 = "afa4d0",
  term6 = "b5cce6",
  term7 = "d8d8d8",
  term8 = "a3a3a3",
  term9 = "b79ce3",
  term10 = "b3e6f1",
  term11 = "f4f4f4",
  term12 = "c0c0c5",
  term13 = "c4b9db",
  term14 = "d1dde9",
  term15 = "ffffff",
}

function M.load()
  local f = io.open(M.scheme_file, "r")
  if not f then
    return fallback
  end
  local content = f:read("*a")
  f:close()
  local ok, data = pcall(vim.json.decode, content)
  if not ok or type(data) ~= "table" or not data.colours then
    return fallback
  end
  return data.colours
end

function M.hex(c)
  if not c or c == "" then
    return "NONE"
  end
  if c:sub(1, 1) == "#" then
    return c
  end
  return "#" .. c
end

function M.hex_to_rgb(c)
  c = c:gsub("^#", "")
  if #c > 6 then
    c = c:sub(1, 6)
  end
  local r = tonumber(c:sub(1, 2), 16)
  local g = tonumber(c:sub(3, 4), 16)
  local b = tonumber(c:sub(5, 6), 16)
  return r, g, b
end

function M.blend(fg, bg, alpha)
  local fr, fg_g, fb = M.hex_to_rgb(fg)
  local br, bg_g, bb = M.hex_to_rgb(bg)
  local r = math.floor(br + alpha * (fr - br) + 0.5)
  local g = math.floor(bg_g + alpha * (fg_g - bg_g) + 0.5)
  local b = math.floor(bb + alpha * (fb - bb) + 0.5)
  r = math.max(0, math.min(255, r))
  g = math.max(0, math.min(255, g))
  b = math.max(0, math.min(255, b))
  return string.format("#%02x%02x%02x", r, g, b)
end

function M.palette()
  local raw = M.load()
  local p = {}
  for k, v in pairs(raw) do
    p[k] = M.hex(v)
  end

  p.none = "NONE"
  p.bg = "NONE"
  p.fg = p.onBackground or "#e5e5e5"

  if not p.yellow then
    p.yellow = p.tertiary or "#eeeeee"
  end
  if not p.success then
    p.success = p.term2 or "#88d8e7"
  end
  if not p.successContainer then
    p.successContainer = M.blend(p.success or "#88d8e7", p.background or "#0e0e0e", 0.2)
  end
  if not p.error then
    p.error = p.term1 or "#a27fe1"
  end

  p.diff_add = M.blend(p.success or "#B5CCBA", p.background or "#0e0e0e", 0.15)
  p.diff_delete = M.blend(p.error or "#d78890", p.background or "#0e0e0e", 0.15)
  p.diff_change = M.blend(p.term4 or "#a3aabe", p.background or "#0e0e0e", 0.15)

  p.git_add = p.success or "#B5CCBA"
  p.git_delete = p.error or "#d78890"
  p.git_change = p.term4 or "#a3aabe"

  return p
end

function M.apply()
  vim.g.colors_name = "caelestia"
  vim.o.background = "dark"
  vim.o.termguicolors = true
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  local palette = M.palette()
  local highlights = require("caelestia.highlights")
  for group, opts in pairs(highlights.generate(palette)) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  for i, color in ipairs(highlights.terminal(palette)) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

function M.watch()
  local uv = vim.uv or vim.loop
  local watcher = uv.new_fs_event()
  if not watcher then
    return
  end

  watcher:start(M.scheme_file, {}, function(err, fname, status)
    if err then
      return
    end
    vim.schedule(function()
      M.apply()
    end)
  end)

  vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function()
      watcher:stop()
    end,
    desc = "Stop caelestia file watcher on exit",
  })
end

return M