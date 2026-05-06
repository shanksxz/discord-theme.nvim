-- discord-theme.nvim — Color Palette
-- Sourced directly from zangetsu02/zed-discord-theme JSON files
-- Two variants: "dark" (Discord Dark) and "onyx" (Discord Onyx)

local M = {}

-- ── Discord Dark ─────────────────────────────────────────────────────────────
M.dark = {
  -- Backgrounds
  bg           = "#121214",   -- editor.background / panel / status bar
  bg_surface   = "#1a1a1e",   -- elevated surface / toolbar / tabs / editor bg
  bg_element   = "#1a1a1e",   -- element.background
  bg_hover     = "#242428",   -- element.hover / active_line
  bg_subheader = "#242428",   -- editor.subheader

  -- Borders
  border         = "#222225",
  border_variant = "#2f363d",
  border_focused = "#5197ed",
  border_disabled= "#242428",

  -- Text
  fg           = "#b5b4b4",   -- text / editor.foreground
  fg_muted     = "#959da5",   -- text.muted
  fg_placeholder= "#6d6d73",  -- text.placeholder / disabled
  fg_accent    = "#5197ed",   -- text.accent / link

  -- Line numbers
  ln           = "#575757",   -- editor.line_number (blended from #dedcd550)
  ln_active    = "#bfbaaa",   -- editor.active_line_number

  -- Search
  search_match = "#504936",  -- search.match_background (blended from #e6cc7744)

  -- Scrollbar
  scroll_thumb = "#262629",  -- (blended from #dedcd510)
  scroll_hover = "#575757",  -- (blended from #dedcd550)

  -- Syntax (exact from JSON)
  syn_attribute   = "#b8a965",
  syn_boolean     = "#4d9375",
  syn_comment     = "#758575",   -- #758575dd stripped alpha
  syn_constant    = "#c99076",
  syn_constructor = "#4d9375",
  syn_enum        = "#e6cc77",
  syn_function    = "#80a665",
  syn_keyword     = "#4d9375",
  syn_number      = "#4c9a91",
  syn_operator    = "#cb7676",
  syn_property    = "#b8a965",
  syn_punctuation = "#666666",
  syn_string      = "#c98a7d",
  syn_string_regex= "#c4704f",
  syn_string_esc  = "#e6cc77",
  syn_tag         = "#4d9375",
  syn_type        = "#5d99a9",
  syn_variable    = "#bd976a",
  syn_embedded    = "#b5b4b4",

  -- Diagnostics / Status
  error    = "#cb7676",
  error_bg = "#3f1c1c",
  warn     = "#e6cc77",
  warn_bg  = "#352e16",
  info     = "#6394bf",
  info_bg  = "#112433",
  hint     = "#628b80",
  hint_bg  = "#102824",

  -- VCS
  git_add      = "#4d9375",
  git_add_bg   = "#1d3528",
  git_delete   = "#cb7676",
  git_delete_bg= "#3f1c1c",
  git_change   = "#6394bf",
  git_conflict = "#d4976c",
  git_conflict_bg = "#352e16",

  -- Cursor / Selection (player 1)
  cursor    = "#5197ed",
  selection = "#273850",    -- (blended from #5197ed3d over #1a1a1e)

  -- Terminal ANSI
  t_black    = "#000000",
  t_br_black = "#777777",
  t_red      = "#cb7676",
  t_green    = "#4d9375",
  t_yellow   = "#e6cc77",
  t_blue     = "#6394bf",
  t_magenta  = "#d9739f",
  t_cyan     = "#5eaab5",
  t_white    = "#dbd7ca",
  t_br_white = "#ffffff",
}

-- ── Discord Onyx ─────────────────────────────────────────────────────────────
-- Same syntax/diagnostic colors, darker backgrounds
M.onyx = vim.tbl_extend("force", M.dark, {
  bg         = "#000000",   -- pure black
  bg_surface = "#070709",   -- elevated surface / editor bg
  bg_element = "#070709",
})

function M.get(variant)
  if variant == "onyx" then
    return M.onyx
  end
  return M.dark
end

return M
