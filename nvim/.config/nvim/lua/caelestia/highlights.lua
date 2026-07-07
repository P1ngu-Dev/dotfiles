local M = {}

local function blend(fg_hex, bg_hex, alpha)
  local function parse(h)
    h = h:gsub("^#", "")
    if #h > 6 then h = h:sub(1, 6) end
    return tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)
  end
  local fr, fg_g, fb = parse(fg_hex)
  local br, bg_g, bb = parse(bg_hex)
  local r = math.max(0, math.min(255, math.floor(br + alpha * (fr - br) + 0.5)))
  local g = math.max(0, math.min(255, math.floor(bg_g + alpha * (fg_g - bg_g) + 0.5)))
  local b = math.max(0, math.min(255, math.floor(bb + alpha * (fb - bb) + 0.5)))
  return string.format("#%02x%02x%02x", r, g, b)
end

function M.generate(p)
  local groups = {}

  local bg = p.bg or "NONE"
  local fg = p.fg or p.onBackground or "#e5e5e5"

  local surface = p.surface or "#0e0e0e"
  local surface_dim = p.surfaceDim or surface
  local surface_container = p.surfaceContainer or "#191919"
  local surface_container_low = p.surfaceContainerLow or "#131313"
  local surface_container_high = p.surfaceContainerHigh or "#1f1f1f"
  local surface_container_highest = p.surfaceContainerHighest or "#252525"
  local surface_variant = p.surfaceVariant or "#252525"
  local surface_bright = p.surfaceBright or "#2c2c2c"
  local on_surface_variant = p.onSurfaceVariant or "#ababab"
  local outline = p.outline or "#757575"
  local outline_variant = p.outlineVariant or "#474747"
  local primary = p.primary or "#c6c6c6"
  local on_primary = p.onPrimary or "#404040"
  local primary_container = p.primaryContainer or "#474747"
  local on_primary_container = p.onPrimaryContainer or "#d0d0d0"
  local secondary = p.secondary or "#9e9e9e"
  local on_secondary = p.onSecondary or "#202020"
  local secondary_container = p.secondaryContainer or "#3b3b3b"
  local on_secondary_container = p.onSecondaryContainer or "#bfbfbf"
  local tertiary = p.tertiary or "#eeeeee"
  local on_tertiary = p.onTertiary or "#57585d"
  local tertiary_container = p.tertiaryContainer or "#dfdfe5"
  local on_tertiary_container = p.onTertiaryContainer or "#4f5054"
  local error = p.error or "#d78890"
  local on_error = p.onError or "#3f0f17"
  local error_container = p.errorContainer or "#71333c"
  local on_error_container = p.onErrorContainer or "#e8a2a9"
  local success = p.success or "#B5CCBA"
  local success_container = p.successContainer or "#374B3E"
  local yellow = p.yellow or p.tertiary or "#eeeeee"

  local term1 = p.term1 or "#a27fe1"
  local term2 = p.term2 or "#88d8e7"
  local term3 = p.term3 or "#ece4e6"
  local term4 = p.term4 or "#a3aabe"
  local term5 = p.term5 or "#afa4d0"
  local term6 = p.term6 or "#b5cce6"
  local term7 = p.term7 or "#d8d8d8"
  local term9 = p.term9 or "#b79ce3"
  local term10 = p.term10 or "#b3e6f1"

  local diff_add = p.diff_add or "#1a2e1d"
  local diff_delete = p.diff_delete or "#2e1a1c"
  local diff_change = p.diff_change or "#1a1e2e"

  groups["Normal"] = { fg = fg, bg = bg }
  groups["NormalNC"] = { fg = fg, bg = bg }
  groups["NormalFloat"] = { fg = fg, bg = surface_container, blend = 15 }
  groups["FloatBorder"] = { fg = outline_variant, bg = bg }
  groups["FloatTitle"] = { fg = primary, bg = bg }
  groups["FloatFooter"] = { fg = on_surface_variant, bg = bg }
  groups["NormalSN"] = { fg = fg, bg = surface_container_low }

  groups["Comment"] = { fg = on_surface_variant, italic = true }
  groups["Todo"] = { fg = primary, bold = true, italic = true }
  groups["Error"] = { fg = error }
  groups["Warning"] = { fg = yellow }
  groups["Information"] = { fg = term4 }
  groups["Hint"] = { fg = term2 }

  groups["LineNr"] = { fg = outline_variant, bg = bg }
  groups["LineNrAbove"] = { fg = outline_variant, bg = bg }
  groups["LineNrBelow"] = { fg = outline_variant, bg = bg }
  groups["CursorLine"] = { bg = surface_container_low }
  groups["CursorLineNr"] = { fg = primary, bold = true, bg = bg }
  groups["CursorColumn"] = { bg = surface_container_low }
  groups["Cursor"] = { fg = on_primary, bg = primary }
  groups["lCursor"] = { fg = on_primary, bg = primary }
  groups["CursorIM"] = { fg = on_primary, bg = primary }
  groups["SignColumn"] = { fg = fg, bg = bg }
  groups["SignColumnSB"] = { fg = fg, bg = surface_container_low }

  groups["ColorColumn"] = { bg = surface_container_low }
  groups["Conceal"] = { fg = outline, bg = bg }
  groups["EndOfBuffer"] = { fg = outline_variant }
  groups["NonText"] = { fg = outline_variant }
  groups["Whitespace"] = { fg = outline_variant }

  groups["Directory"] = { fg = term4, bold = true }
  groups["Title"] = { fg = primary, bold = true }

  groups["FoldColumn"] = { fg = outline_variant, bg = bg }
  groups["Folded"] = { fg = on_surface_variant, bg = surface_container_low, italic = true }

  groups["IncSearch"] = { fg = on_primary, bg = primary }
  groups["CurSearch"] = { fg = on_primary, bg = primary }
  groups["Search"] = { fg = on_primary, bg = primary_container }
  groups["Substitute"] = { fg = on_primary, bg = term5 }

  groups["MatchParen"] = { fg = primary, bg = primary_container, bold = true }
  groups["ModeMsg"] = { fg = on_surface_variant, bold = true }
  groups["MsgArea"] = { fg = fg, bg = bg }
  groups["MoreMsg"] = { fg = term4, bold = true }
  groups["Question"] = { fg = term4 }

  groups["Pmenu"] = { fg = fg, bg = surface_container_high, blend = 15 }
  groups["PmenuSbar"] = { bg = surface_container_highest }
  groups["PmenuSel"] = { fg = on_primary, bg = primary_container }
  groups["PmenuThumb"] = { bg = outline_variant }
  groups["PmenuMatch"] = { fg = term5, bg = surface_container_high }
  groups["PmenuMatchSel"] = { fg = term5, bg = primary_container }

  groups["QuickFixLine"] = { bg = surface_container_low }
  groups["SpellBad"] = { fg = error, undercurl = true }
  groups["SpellCap"] = { fg = yellow, undercurl = true }
  groups["SpellLocal"] = { fg = term4, undercurl = true }
  groups["SpellRare"] = { fg = term5, undercurl = true }

  groups["StatusLine"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["StatusLineNC"] = { fg = outline_variant, bg = surface_container_low }
  groups["StatusLineNormal"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["StatusLineInsert"] = { fg = term2, bg = surface_container_low }
  groups["StatusLineVisual"] = { fg = term5, bg = surface_container_low }
  groups["StatusLineReplace"] = { fg = error, bg = surface_container_low }
  groups["StatusLineCommand"] = { fg = term4, bg = surface_container_low }
  groups["StatusLineTerminal"] = { fg = term6, bg = surface_container_low }

  groups["TabLine"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["TabLineFill"] = { fg = fg, bg = bg }
  groups["TabLineSel"] = { fg = primary, bg = surface_container, bold = true }

  groups["VertSplit"] = { fg = outline_variant, bg = bg }
  groups["WinSeparator"] = { fg = outline_variant, bg = bg }
  groups["Visual"] = { bg = surface_container }
  groups["VisualNOS"] = { bg = surface_container }

  groups["WildMenu"] = { fg = on_primary, bg = primary }

  groups["WinBar"] = { fg = primary, bg = bg, bold = true }
  groups["WinBarNC"] = { fg = on_surface_variant, bg = bg }

  groups["Constant"] = { fg = tertiary }
  groups["String"] = { fg = term2 }
  groups["Character"] = { fg = term2 }
  groups["Number"] = { fg = term3 }
  groups["Boolean"] = { fg = term5 }
  groups["Float"] = { fg = term3 }

  groups["Identifier"] = { fg = fg }
  groups["Function"] = { fg = term4, bold = true }

  groups["Statement"] = { fg = term5, bold = true }
  groups["Conditional"] = { fg = term5 }
  groups["Repeat"] = { fg = term5 }
  groups["Label"] = { fg = term1 }
  groups["Operator"] = { fg = term5 }
  groups["Keyword"] = { fg = term1, bold = true }
  groups["Exception"] = { fg = error, bold = true }

  groups["Include"] = { fg = term5 }
  groups["Define"] = { fg = term5 }
  groups["Macro"] = { fg = term5 }
  groups["PreProc"] = { fg = term5 }
  groups["PreCondit"] = { fg = term5 }

  groups["Type"] = { fg = term6 }
  groups["StorageClass"] = { fg = term1 }
  groups["Structure"] = { fg = term6 }
  groups["Typedef"] = { fg = term6 }

  groups["Special"] = { fg = tertiary }
  groups["SpecialChar"] = { fg = term3 }
  groups["Tag"] = { fg = term4, bold = true }
  groups["Delimiter"] = { fg = on_surface_variant }
  groups["SpecialComment"] = { fg = on_surface_variant, italic = true }
  groups["Debug"] = { fg = error }

  groups["Added"] = { fg = success }
  groups["Changed"] = { fg = term4 }
  groups["Removed"] = { fg = error }

  groups["DiffAdd"] = { bg = diff_add }
  groups["DiffChange"] = { bg = diff_change }
  groups["DiffDelete"] = { bg = diff_delete }
  groups["DiffText"] = { bg = surface_container }

  groups["@variable"] = { fg = fg }
  groups["@variable.builtin"] = { fg = term4, italic = true }
  groups["@variable.parameter"] = { fg = fg, italic = true }
  groups["@variable.parameter.reference"] = { fg = fg, italic = true }
  groups["@variable.member"] = { fg = fg }

  groups["@function"] = { fg = term4, bold = true }
  groups["@function.call"] = { fg = term4 }
  groups["@function.builtin"] = { fg = term2, italic = true }
  groups["@function.method"] = { fg = term4, bold = true }
  groups["@function.method.call"] = { fg = term4 }

  groups["@constructor"] = { fg = term6 }
  groups["@operator"] = { fg = term5 }

  groups["@keyword"] = { fg = term1, bold = true }
  groups["@keyword.function"] = { fg = term1 }
  groups["@keyword.operator"] = { fg = term5 }
  groups["@keyword.return"] = { fg = term5 }
  groups["@keyword.conditional"] = { fg = term5 }
  groups["@keyword.repeat"] = { fg = term5 }
  groups["@keyword.debug"] = { fg = error }
  groups["@keyword.exception"] = { fg = error, bold = true }
  groups["@keyword.import"] = { fg = term5 }
  groups["@keyword.directive"] = { fg = term5 }
  groups["@keyword.directive.define"] = { fg = term5 }
  groups["@keyword.storage"] = { fg = term1 }
  groups["@keyword.coroutine"] = { fg = term1 }
  groups["@keywordModifier"] = { fg = term1 }

  groups["@conditional"] = { fg = term5 }
  groups["@repeat"] = { fg = term5 }
  groups["@debug"] = { fg = error }
  groups["@label"] = { fg = term1 }
  groups["@include"] = { fg = term5 }
  groups["@exception"] = { fg = error, bold = true }

  groups["@type"] = { fg = term6 }
  groups["@type.builtin"] = { fg = term6, italic = true }
  groups["@type.definition"] = { fg = term6 }
  groups["@type.qualifier"] = { fg = term1 }
  groups["@type.annotation"] = { fg = on_surface_variant, italic = true }

  groups["@attribute"] = { fg = term5 }
  groups["@property"] = { fg = term4 }
  groups["@field"] = { fg = term4 }

  groups["@literal"] = { fg = tertiary }
  groups["@string"] = { fg = term2 }
  groups["@string.regex"] = { fg = term1 }
  groups["@string.escape"] = { fg = term5 }
  groups["@string.special"] = { fg = term3 }
  groups["@string.special.url"] = { fg = term4, undercurl = true }
  groups["@string.special.path"] = { fg = term4, undercurl = true }

  groups["@character"] = { fg = term2 }
  groups["@character.special"] = { fg = term3 }

  groups["@boolean"] = { fg = term5 }
  groups["@number"] = { fg = term3 }
  groups["@number.float"] = { fg = term3 }
  groups["@float"] = { fg = term3 }
  groups["@integer"] = { fg = term3 }

  groups["@parameter"] = { fg = fg, italic = true }
  groups["@parameter.reference"] = { fg = fg, italic = true }

  groups["@comment"] = { fg = on_surface_variant, italic = true }
  groups["@comment.documentation"] = { fg = on_surface_variant, italic = true }
  groups["@comment.error"] = { fg = error, bold = true, italic = true }
  groups["@comment.warning"] = { fg = yellow, bold = true, italic = true }
  groups["@comment.todo"] = { fg = primary, bold = true, italic = true }
  groups["@comment.note"] = { fg = term4, bold = true, italic = true }
  groups["@comment.unresolved"] = { fg = outline, italic = true }

  groups["@punctuation.delimiter"] = { fg = on_surface_variant }
  groups["@punctuation.bracket"] = { fg = on_surface_variant }
  groups["@punctuation.special"] = { fg = term5 }
  groups["@punctuation.separator"] = { fg = on_surface_variant }

  groups["@tag"] = { fg = term1, bold = true }
  groups["@tag.attribute"] = { fg = term4 }
  groups["@tag.delimiter"] = { fg = on_surface_variant }

  groups["@markup"] = { fg = fg }
  groups["@markup.strong"] = { fg = fg, bold = true }
  groups["@markup.italic"] = { fg = fg, italic = true }
  groups["@markup.strong.italic"] = { fg = fg, bold = true, italic = true }
  groups["@markup.strikethrough"] = { fg = on_surface_variant, strikethrough = true }
  groups["@markup.underline"] = { fg = fg, underline = true }
  groups["@markup.heading"] = { fg = primary, bold = true }
  groups["@markup.heading.1"] = { fg = term1, bold = true }
  groups["@markup.heading.2"] = { fg = term2, bold = true }
  groups["@markup.heading.3"] = { fg = term3, bold = true }
  groups["@markup.heading.4"] = { fg = term4, bold = true }
  groups["@markup.heading.5"] = { fg = term5, bold = true }
  groups["@markup.heading.6"] = { fg = term6, bold = true }
  groups["@markup.link"] = { fg = term4, underline = true }
  groups["@markup.link.label"] = { fg = secondary }
  groups["@markup.link.url"] = { fg = term4, underline = true }
  groups["@markup.list"] = { fg = primary }
  groups["@markup.list.checked"] = { fg = success }
  groups["@markup.list.unchecked"] = { fg = outline }
  groups["@markup.raw"] = { fg = term2 }
  groups["@markup.raw.block"] = { fg = term2, bg = surface_container_low }
  groups["@markup.math"] = { fg = term5 }
  groups["@markup.quote"] = { fg = on_surface_variant, italic = true }

  groups["@text"] = { fg = fg }
  groups["@text.danger"] = { fg = error, bold = true }
  groups["@text.diff.add"] = { fg = success }
  groups["@text.diff.delete"] = { fg = error }
  groups["@text.emphasis"] = { fg = fg, italic = true }
  groups["@text.environment"] = { fg = term5 }
  groups["@text.environment.name"] = { fg = term5, bold = true }
  groups["@text.literal"] = { fg = term2 }
  groups["@text.note"] = { fg = term4, italic = true }
  groups["@text.reference"] = { fg = term4, underline = true }
  groups["@text.strike"] = { fg = on_surface_variant, strikethrough = true }
  groups["@text.strong"] = { fg = fg, bold = true }
  groups["@text.title"] = { fg = primary, bold = true }
  groups["@text.todo"] = { fg = primary, bold = true, italic = true }
  groups["@text.underline"] = { fg = fg, underline = true }
  groups["@text.uri"] = { fg = term4, underline = true }
  groups["@text.warning"] = { fg = yellow, bold = true, italic = true }

  groups["@embedded"] = { fg = fg }

  groups["@diagnostic.error"] = { link = "DiagnosticError" }

  groups["DiagnosticError"] = { fg = error }
  groups["DiagnosticWarn"] = { fg = yellow }
  groups["DiagnosticInfo"] = { fg = term4 }
  groups["DiagnosticHint"] = { fg = term2 }
  groups["DiagnosticOk"] = { fg = success }

  groups["DiagnosticVirtualTextError"] = { fg = error, bg = diff_delete }
  groups["DiagnosticVirtualTextWarn"] = { fg = yellow, bg = blend(yellow, surface, 0.15) }
  groups["DiagnosticVirtualTextInfo"] = { fg = term4, bg = diff_change }
  groups["DiagnosticVirtualTextHint"] = { fg = term2, bg = diff_add }
  groups["DiagnosticVirtualTextOk"] = { fg = success, bg = diff_add }

  groups["DiagnosticFloatingError"] = { fg = error, bg = surface_container }
  groups["DiagnosticFloatingWarn"] = { fg = yellow, bg = surface_container }
  groups["DiagnosticFloatingInfo"] = { fg = term4, bg = surface_container }
  groups["DiagnosticFloatingHint"] = { fg = term2, bg = surface_container }
  groups["DiagnosticFloatingOk"] = { fg = success, bg = surface_container }

  groups["DiagnosticSignError"] = { fg = error }
  groups["DiagnosticSignWarn"] = { fg = yellow }
  groups["DiagnosticSignInfo"] = { fg = term4 }
  groups["DiagnosticSignHint"] = { fg = term2 }
  groups["DiagnosticSignOk"] = { fg = success }

  groups["DiagnosticUnderlineError"] = { fg = error, undercurl = true }
  groups["DiagnosticUnderlineWarn"] = { fg = yellow, undercurl = true }
  groups["DiagnosticUnderlineInfo"] = { fg = term4, undercurl = true }
  groups["DiagnosticUnderlineHint"] = { fg = term2, undercurl = true }

  groups["DiagnosticDeprecated"] = { fg = outline, strikethrough = true }
  groups["DiagnosticUnnecessary"] = { fg = on_surface_variant, underdashed = true }

  groups["GitSignsAdd"] = { fg = success }
  groups["GitSignsChange"] = { fg = term4 }
  groups["GitSignsDelete"] = { fg = error }
  groups["GitSignsAddNr"] = { fg = success }
  groups["GitSignsChangeNr"] = { fg = term4 }
  groups["GitSignsDeleteNr"] = { fg = error }
  groups["GitSignsAddLn"] = { bg = diff_add }
  groups["GitSignsChangeLn"] = { bg = diff_change }
  groups["GitSignsDeleteLn"] = { bg = diff_delete }
  groups["GitSignsCurrentLineBlame"] = { fg = on_surface_variant, italic = true }

  groups["GitSignsAddInline"] = { bg = diff_add }
  groups["GitSignsChangeInline"] = { bg = diff_change }
  groups["GitSignsDeleteInline"] = { bg = diff_delete }

  groups["IlluminatedWordText"] = { bg = surface_container }
  groups["IlluminatedWordRead"] = { bg = surface_container }
  groups["IlluminatedWordWrite"] = { bg = surface_container }

  groups["NavicIconsFile"] = { fg = term4 }
  groups["NavicIconsModule"] = { fg = term5 }
  groups["NavicIconsNamespace"] = { fg = term6 }
  groups["NavicIconsPackage"] = { fg = term4 }
  groups["NavicIconsClass"] = { fg = term1 }
  groups["NavicIconsMethod"] = { fg = term4 }
  groups["NavicIconsProperty"] = { fg = term4 }
  groups["NavicIconsField"] = { fg = term4 }
  groups["NavicIconsConstructor"] = { fg = term6 }
  groups["NavicIconsEnum"] = { fg = term5 }
  groups["NavicIconsInterface"] = { fg = term6 }
  groups["NavicIconsFunction"] = { fg = term4 }
  groups["NavicIconsVariable"] = { fg = fg }
  groups["NavicIconsConstant"] = { fg = term3 }
  groups["NavicIconsString"] = { fg = term2 }
  groups["NavicIconsNumber"] = { fg = term3 }
  groups["NavicIconsBoolean"] = { fg = term5 }
  groups["NavicIconsArray"] = { fg = term3 }
  groups["NavicIconsObject"] = { fg = term3 }
  groups["NavicIconsKey"] = { fg = term1 }
  groups["NavicIconsNull"] = { fg = on_surface_variant }
  groups["NavicIconsEnumMember"] = { fg = term5 }
  groups["NavicIconsStruct"] = { fg = term6 }
  groups["NavicIconsEvent"] = { fg = term5 }
  groups["NavicIconsOperator"] = { fg = term5 }
  groups["NavicIconsTypeParameter"] = { fg = term6 }
  groups["NavicText"] = { fg = fg }
  groups["NavicSeparator"] = { fg = outline_variant }

  groups["TelescopeNormal"] = groups["TelescopeNormal"]
  groups["TelescopeNormal"] = { fg = fg, bg = bg }
  groups["TelescopeBorder"] = { fg = outline_variant, bg = bg }
  groups["TelescopeTitle"] = { fg = primary, bg = bg, bold = true }
  groups["TelescopePrompt"] = { fg = fg, bg = surface_container }
  groups["TelescopePromptBorder"] = { fg = outline_variant, bg = surface_container }
  groups["TelescopePromptPrefix"] = { fg = primary, bg = surface_container, bold = true }
  groups["TelescopePromptCounter"] = { fg = on_surface_variant, bg = surface_container }
  groups["TelescopeMatching"] = { fg = primary, bold = true }
  groups["TelescopeSelection"] = { bg = surface_container, bold = true }
  groups["TelescopeSelectionCaret"] = { fg = primary, bg = surface_container, bold = true }
  groups["TelescopeMultiSelection"] = { fg = term2, bg = surface_container }
  groups["TelescopeMultiIcon"] = { fg = term2 }
  groups["TelescopePreviewNormal"] = { fg = fg, bg = bg }
  groups["TelescopePreviewBorder"] = { fg = outline_variant, bg = bg }
  groups["TelescopePreviewLine"] = { bg = surface_container_low }
  groups["TelescopePreviewMatch"] = { fg = primary, bold = true }
  groups["TelescopePreviewTitle"] = { fg = term4, bg = bg, bold = true }
  groups["TelescopeResultsNormal"] = { fg = fg, bg = bg }
  groups["TelescopeResultsBorder"] = { fg = outline_variant, bg = bg }
  groups["TelescopeResultsTitle"] = { fg = term4, bg = bg, bold = true }
  groups["TelescopeResultsClass"] = { fg = term6 }
  groups["TelescopeResultsConstant"] = { fg = tertiary }
  groups["TelescopeResultsField"] = { fg = term4 }
  groups["TelescopeResultsFunction"] = { fg = term4 }
  groups["TelescopeResultsMethod"] = { fg = term4 }
  groups["TelescopeResultsOperator"] = { fg = term5 }
  groups["TelescopeResultsStruct"] = { fg = term6 }
  groups["TelescopeResultsVariable"] = { fg = fg }
  groups["TelescopeResultsLineNr"] = { fg = on_surface_variant }
  groups["TelescopeResultsDiffAdd"] = { fg = success }
  groups["TelescopeResultsDiffChange"] = { fg = term4 }
  groups["TelescopeResultsDiffDelete"] = { fg = error }
  groups["TelescopeResultsDiffUntracked"] = { fg = term5 }

  groups["WhichKey"] = { fg = fg }
  groups["WhichKeyGroup"] = { fg = term5, bold = true }
  groups["WhichKeyDesc"] = { fg = on_surface_variant }
  groups["WhichKeySeperator"] = { fg = outline_variant }
  groups["WhichKeySeparator"] = { fg = outline_variant }
  groups["WhichKeyFloat"] = { bg = surface_container, blend = 15 }
  groups["WhichKeyValue"] = { fg = outline }
  groups["WhichKeyBorder"] = { fg = outline_variant, bg = bg }

  groups["NeoTreeNormal"] = { fg = fg, bg = surface_container_low }
  groups["NeoTreeNormalNC"] = { fg = fg, bg = surface_container_low }
  groups["NeoTreeDimText"] = { fg = outline_variant }
  groups["NeoTreeDirectoryIcon"] = { fg = term4, bold = true }
  groups["NeoTreeDirectoryName"] = { fg = term4 }
  groups["NeoTreeFileName"] = { fg = fg }
  groups["NeoTreeFileNameOpened"] = { fg = primary, bold = true }
  groups["NeoTreeFilterTerm"] = { fg = term5, bold = true }
  groups["NeoTreeDotfile"] = { fg = outline }
  groups["NeoTreeFileStats"] = { fg = on_surface_variant }
  groups["NeoTreeRootName"] = { fg = primary, bold = true }
  groups["NeoTreeGitAdded"] = { fg = success }
  groups["NeoTreeGitConflict"] = { fg = yellow, bold = true }
  groups["NeoTreeGitDeleted"] = { fg = error }
  groups["NeoTreeGitIgnored"] = { fg = outline }
  groups["NeoTreeGitModified"] = { fg = term4 }
  groups["NeoTreeGitUnstaged"] = { fg = term4 }
  groups["NeoTreeGitUntracked"] = { fg = term5 }
  groups["NeoTreeGitStaged"] = { fg = success }
  groups["NeoTreeIndentMarker"] = { fg = outline_variant }
  groups["NeoTreeSymbolicLinkTarget"] = { fg = term2 }
  groups["NeoTreeTitleBar"] = { fg = primary, bg = surface_container }

  groups["NvimTreeNormal"] = { fg = fg, bg = surface_container_low }
  groups["NvimTreeFolderIcon"] = { fg = term4, bold = true }
  groups["NvimTreeFolderName"] = { fg = term4 }
  groups["NvimTreeOpenedFolderName"] = { fg = term4, bold = true }
  groups["NvimTreeEmptyFolderName"] = { fg = on_surface_variant }
  groups["NvimTreeRootFolder"] = { fg = primary, bold = true }
  groups["NvimTreeGitDirIcon"] = { fg = term5 }
  groups["NvimTreeIndentMarker"] = { fg = outline_variant }

  groups["DashboardHeader"] = { fg = term1, bold = true }
  groups["DashboardCenter"] = { fg = primary, bold = true }
  groups["DashboardFooter"] = { fg = on_surface_variant, italic = true }
  groups["DashboardShortCut"] = { fg = term4 }
  groups["DashboardDesc"] = { fg = primary }
  groups["DashboardKey"] = { fg = term5 }
  groups["DashboardIcon"] = { fg = term1 }

  groups["AlphaHeader"] = { fg = term1, bold = true }
  groups["AlphaButtons"] = { fg = primary }
  groups["AlphaShortcut"] = { fg = term4 }
  groups["AlphaFooter"] = { fg = on_surface_variant, italic = true }
  groups["AlphaGroupName"] = { fg = term5 }

  groups["MiniStarterHeader"] = { fg = term1, bold = true }
  groups["MiniStarterItem"] = { fg = primary }
  groups["MiniStarterItemBullet"] = { fg = outline_variant }
  groups["MiniStarterItemPrefix"] = { fg = term4 }
  groups["MiniStarterSection"] = { fg = on_surface_variant, bold = true }
  groups["MiniStarterFooter"] = { fg = on_surface_variant, italic = true }

  groups["LazyProgressDone"] = { fg = success }
  groups["LazyProgressTodo"] = { fg = outline_variant }
  groups["LazyCommit"] = { fg = on_surface_variant }
  groups["LazyCommitIssue"] = { fg = term5 }
  groups["LazyH1"] = { fg = on_primary, bg = primary_container, bold = true }
  groups["LazyH2"] = { fg = primary, bold = true }
  groups["LazyButton"] = { fg = on_primary, bg = primary }
  groups["LazyButtonActive"] = { fg = on_primary_container, bg = primary, bold = true }
  groups["LazyDimmed"] = { fg = on_surface_variant }
  groups["LazySpecial"] = { fg = term5 }

  groups["NotifyBackground"] = { bg = bg }
  groups["NotifyERRORBorder"] = { fg = error }
  groups["NotifyWARNBorder"] = { fg = yellow }
  groups["NotifyINFOBorder"] = { fg = term4 }
  groups["NotifyDEBUGBorder"] = { fg = outline_variant }
  groups["NotifyTRACEBorder"] = { fg = on_surface_variant }
  groups["NotifyERRORIcon"] = { fg = error }
  groups["NotifyWARNIcon"] = { fg = yellow }
  groups["NotifyINFOIcon"] = { fg = term4 }
  groups["NotifyDEBUGIcon"] = { fg = outline }
  groups["NotifyTRACEIcon"] = { fg = on_surface_variant }
  groups["NotifyERRORTitle"] = { fg = error, bold = true }
  groups["NotifyWARNTitle"] = { fg = yellow, bold = true }
  groups["NotifyINFOTitle"] = { fg = term4, bold = true }
  groups["NotifyDEBUGTitle"] = { fg = outline, bold = true }
  groups["NotifyTRACETitle"] = { fg = on_surface_variant, bold = true }
  groups["NotifyERRORBody"] = { fg = fg }
  groups["NotifyWARNBody"] = { fg = fg }
  groups["NotifyINFOBody"] = { fg = fg }
  groups["NotifyDEBUGBody"] = { fg = on_surface_variant }
  groups["NotifyTRACEBody"] = { fg = on_surface_variant }

  groups["NoiceCmdline"] = { fg = fg }
  groups["NoiceCmdlineIcon"] = { fg = primary }
  groups["NoiceCmdlinePopup"] = { fg = fg, bg = surface_container }
  groups["NoiceCmdlinePopupBorder"] = { fg = outline_variant }
  groups["NoiceCmdlinePrompt"] = { fg = primary }
  groups["NoiceConfirm"] = { fg = fg, bg = surface_container }
  groups["NoiceConfirmBorder"] = { fg = primary }
  groups["NoiceCursor"] = { bg = surface_container }
  groups["NoiceFormatProgressDone"] = { fg = on_primary, bg = primary }
  groups["NoiceFormatProgressTodo"] = { fg = on_surface_variant, bg = surface_container }
  groups["NoiceLspProgressClient"] = { fg = primary }
  groups["NoiceLspProgressSpinner"] = { fg = term5 }
  groups["NoiceLspProgressTitle"] = { fg = primary, bold = true }
  groups["NoiceMini"] = { fg = fg, bg = surface_container }
  groups["NoicePopup"] = { fg = fg, bg = surface_container }
  groups["NoicePopupBorder"] = { fg = outline_variant }
  groups["NoicePopupTitle"] = { fg = primary, bold = true }

  groups["MiniIndentscopeSymbol"] = { fg = outline_variant }
  groups["MiniIndentscopeSymbolOff"] = { fg = outline_variant }
  groups["MiniJump"] = { bg = primary, fg = on_primary }
  groups["MiniJump2dSpot"] = { fg = term3, bold = true }
  groups["MiniStatuslineFilename"] = { fg = on_surface_variant, bg = surface_container }
  groups["MiniStatuslineModeInsert"] = { fg = on_primary, bg = term2, bold = true }
  groups["MiniStatuslineModeNormal"] = { fg = on_primary, bg = primary }
  groups["MiniStatuslineModeReplace"] = { fg = on_primary, bg = error }
  groups["MiniStatuslineModeVisual"] = { fg = on_primary, bg = term5 }
  groups["MiniStatuslineModeCommand"] = { fg = on_primary, bg = term4 }
  groups["MiniStatuslineDevinfo"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["MiniStatuslineFileinfo"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["MiniTablineCurrent"] = { fg = primary, bg = surface_container, bold = true }
  groups["MiniTablineFill"] = { bg = bg }
  groups["MiniTablineHidden"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["MiniTablineModifiedCurrent"] = { fg = term4, bg = surface_container, bold = true }
  groups["MiniTablineModifiedHidden"] = { fg = term4, bg = surface_container_low }
  groups["MiniCompletionActiveParameter"] = { underline = true }

  groups["BufferLineBackground"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["BufferLineBufferVisible"] = { fg = on_surface_variant, bg = surface_container_low }
  groups["BufferLineBufferSelected"] = { fg = primary, bg = surface_container, bold = true }
  groups["BufferLineTab"] = { fg = primary, bg = surface_container, bold = true }
  groups["BufferLineTabSelected"] = { fg = primary, bg = surface_container, bold = true }
  groups["BufferLineTabClose"] = { fg = outline_variant }
  groups["BufferLineSeparator"] = { fg = outline_variant, bg = bg }
  groups["BufferLineSeparatorVisible"] = { fg = outline_variant, bg = surface_container_low }
  groups["BufferLineSeparatorSelected"] = { fg = outline_variant, bg = surface_container }
  groups["BufferLineCloseButton"] = { fg = outline }
  groups["BufferLineCloseButtonVisible"] = { fg = outline }
  groups["BufferLineCloseButtonSelected"] = { fg = error }
  groups["BufferLineModified"] = { fg = term4 }
  groups["BufferLineModifiedVisible"] = { fg = term4 }
  groups["BufferLineModifiedSelected"] = { fg = success }
  groups["BufferLineError"] = { fg = error }
  groups["BufferLineErrorDiagnostic"] = { fg = error }
  groups["BufferLineHint"] = { fg = term2 }
  groups["BufferLineHintDiagnostic"] = { fg = term2 }
  groups["BufferLineInfo"] = { fg = term4 }
  groups["BufferLineInfoDiagnostic"] = { fg = term4 }
  groups["BufferLineWarning"] = { fg = yellow }
  groups["BufferLineWarningDiagnostic"] = { fg = yellow }
  groups["BufferLineNumbers"] = { fg = outline_variant }
  groups["BufferLineNumbersVisible"] = { fg = outline_variant }
  groups["BufferLineNumbersSelected"] = { fg = primary }
  groups["BufferLineIndicatorSelected"] = { fg = primary }
  groups["BufferLinePick"] = { fg = term3, bold = true }
  groups["BufferLinePickSelected"] = { fg = term3, bold = true }
  groups["BufferLinePickVisible"] = { fg = term3, bold = true }

  groups["CmpItemAbbr"] = { fg = fg }
  groups["CmpItemAbbrDeprecated"] = { fg = on_surface_variant, strikethrough = true }
  groups["CmpItemAbbrMatch"] = { fg = primary, bold = true }
  groups["CmpItemAbbrMatchFuzzy"] = { fg = primary, bold = true }
  groups["CmpItemKind"] = { fg = term5 }
  groups["CmpItemKindClass"] = { fg = term6 }
  groups["CmpItemKindColor"] = { fg = term5 }
  groups["CmpItemKindConstant"] = { fg = term3 }
  groups["CmpItemKindConstructor"] = { fg = term6 }
  groups["CmpItemKindEnum"] = { fg = term5 }
  groups["CmpItemKindEnumMember"] = { fg = term5 }
  groups["CmpItemKindEvent"] = { fg = term5 }
  groups["CmpItemKindField"] = { fg = term4 }
  groups["CmpItemKindFile"] = { fg = term4 }
  groups["CmpItemKindFolder"] = { fg = term4 }
  groups["CmpItemKindFunction"] = { fg = term4 }
  groups["CmpItemKindInterface"] = { fg = term6 }
  groups["CmpItemKindKeyword"] = { fg = term1 }
  groups["CmpItemKindMethod"] = { fg = term4 }
  groups["CmpItemKindModule"] = { fg = term5 }
  groups["CmpItemKindOperator"] = { fg = term5 }
  groups["CmpItemKindProperty"] = { fg = term4 }
  groups["CmpItemKindReference"] = { fg = term4 }
  groups["CmpItemKindSnippet"] = { fg = on_surface_variant }
  groups["CmpItemKindStruct"] = { fg = term6 }
  groups["CmpItemKindText"] = { fg = fg }
  groups["CmpItemKindTypeParameter"] = { fg = term6 }
  groups["CmpItemKindUnit"] = { fg = term3 }
  groups["CmpItemKindValue"] = { fg = term3 }
  groups["CmpItemKindVariable"] = { fg = fg }
  groups["CmpItemMenu"] = { fg = on_surface_variant }

  groups["LspReferenceText"] = { bg = surface_container }
  groups["LspReferenceRead"] = { bg = surface_container }
  groups["LspReferenceWrite"] = { bg = surface_container }
  groups["LspSignatureActiveParameter"] = { underline = true }
  groups["LspInlayHint"] = { fg = on_surface_variant, bg = surface_container_low, italic = true }

  groups[".rendermarkdownH1"] = { link = "@markup.heading.1" }
  groups["rendermarkdownH2"] = { link = "@markup.heading.2" }
  groups["rendermarkdownH3"] = { link = "@markup.heading.3" }
  groups["rendermarkdownH4"] = { link = "@markup.heading.4" }
  groups["rendermarkdownH5"] = { link = "@markup.heading.5" }
  groups["rendermarkdownH6"] = { link = "@markup.heading.6" }
  groups["rendermarkdownCode"] = { link = "@markup.raw" }
  groups["rendermarkdownBullet"] = { link = "@markup.list" }
  groups["rendermarkdownCheckBoxChecked"] = { link = "@markup.list.checked" }
  groups["rendermarkdownCheckBoxUnchecked"] = { link = "@markup.list.unchecked" }
  groups["rendermarkdownLink"] = { link = "@markup.link" }
  groups["rendermarkdownTableHead"] = { fg = primary }
  groups["rendermarkdownTableRow"] = { fg = outline_variant }
  groups["rendermarkdownSuccess"] = { fg = success }
  groups["rendermarkdownInfo"] = { fg = term4 }
  groups["rendermarkdownHint"] = { fg = term2 }

  groups["TreesitterContext"] = { bg = surface_container, bold = true }
  groups["TreesitterContextLineNumber"] = { fg = primary, bg = surface_container }

  groups["IndentBlanklineChar"] = { fg = outline_variant, nocombine = true }
  groups["IndentBlanklineContextChar"] = { fg = on_surface_variant, nocombine = true }
  groups["IndentBlanklineSpaceChar"] = { fg = outline_variant, nocombine = true }
  groups["IndentBlanklineContextStart"] = { underline = true }

  groups["HopNextKey"] = { fg = primary, bold = true }
  groups["HopNextKey1"] = { fg = term2, bold = true }
  groups["HopNextKey2"] = { fg = term10 }
  groups["HopUnmatched"] = { fg = outline }

  groups["FlashLabel"] = { fg = on_primary, bg = primary, bold = true }
  groups["FlashMatch"] = { fg = on_primary, bg = primary_container }
  groups["FlashCurrent"] = { fg = primary, bg = surface_container }
  groups["FlashBackdrop"] = { fg = outline }
  groups["FlashPrompt"] = { fg = primary }
  groups["FlashPromptIcon"] = { fg = term5 }

  groups["AerialGuide"] = { fg = outline_variant }
  groups["AerialLine"] = { bg = surface_container }

  groups["TroubleNormal"] = { fg = fg, bg = bg }
  groups["TroubleText"] = { fg = fg }
  groups["TroubleCount"] = { fg = primary }
  groups["TroublemSource"] = { fg = on_surface_variant, italic = true }

  groups["LirDir"] = { fg = term4, bold = true }
  groups["LirSymLink"] = { fg = term2 }

  groups["LeapMatch"] = { fg = primary, bg = primary_container, bold = true }
  groups["LeapLabelPrimary"] = { fg = primary, bold = true }
  groups["LeapLabelSecondary"] = { fg = term5, bold = true }
  groups["LeapBackdrop"] = { fg = outline }

  groups["DapBreakpoint"] = { fg = error }
  groups["DapStopped"] = { fg = yellow }
  groups["DapLogPoint"] = { fg = term4 }
  groups["DapBreakpointLine"] = { bg = diff_delete }
  groups["DapStoppedLine"] = { bg = blend(yellow, surface, 0.15) }

  groups["VarComposed"] = { fg = term4 }
  groups["VarFetching"] = { fg = term5 }

  groups["SnippetTabstop"] = { bg = surface_container }

  groups["@lsp.type.class"] = { link = "@type" }
  groups["@lsp.type.decorator"] = { link = "@function" }
  groups["@lsp.type.enum"] = { link = "@type" }
  groups["@lsp.type.enumMember"] = { link = "@constant" }
  groups["@lsp.type.function"] = { link = "@function" }
  groups["@lsp.type.interface"] = { link = "@type" }
  groups["@lsp.type.macro"] = { link = "@function" }
  groups["@lsp.type.method"] = { link = "@function.method" }
  groups["@lsp.type.namespace"] = { link = "Identifier" }
  groups["@lsp.type.parameter"] = { link = "@parameter" }
  groups["@lsp.type.property"] = { link = "@property" }
  groups["@lsp.type.struct"] = { link = "@type" }
  groups["@lsp.type.type"] = { link = "@type" }
  groups["@lsp.type.typeParameter"] = { link = "@type" }
  groups["@lsp.type.variable"] = { link = "@variable" }

  return groups
end

function M.terminal(p)
  local t = p
  return {
    t.term0 or "#343434",
    t.term1 or "#a27fe1",
    t.term2 or "#88d8e7",
    t.term3 or "#ece4e6",
    t.term4 or "#a3aabe",
    t.term5 or "#afa4d0",
    t.term6 or "#b5cce6",
    t.term7 or "#d8d8d8",
    t.term8 or "#a3a3a3",
    t.term9 or "#b79ce3",
    t.term10 or "#b3e6f1",
    t.term11 or "#f4f4f4",
    t.term12 or "#c0c0c5",
    t.term13 or "#c4b9db",
    t.term14 or "#d1dde9",
    t.term15 or "#ffffff",
  }
end

return M