-- discord-theme.nvim
-- Neovim port of zangetsu02/zed-discord-theme
-- Two variants: "discord-theme" (Discord Dark) and "discord-theme-onyx" (Discord Onyx)
-- MIT License

local M = {}

M.options = {
  -- "dark" or "onyx"
  variant = "dark",
  -- Enable plugin integrations
  integrations = true,
  -- Override any highlight group after the theme loads
  -- Example: overrides = { Normal = { bg = "#000000" } }
  overrides = {},
}

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", M.options, opts or {})
end

function M.load(variant)
  variant = variant or M.options.variant

  -- Reset highlights
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.g.colors_name = variant == "onyx" and "discord-onyx" or "discord"
  vim.o.termguicolors = true

  local palette = require("discord_theme.palette")
  local c = palette.get(variant)

  require("discord_theme.highlights").setup(c)

  if M.options.integrations then
    require("discord_theme.integrations").setup(c)
  end

  -- User overrides
  for group, opts in pairs(M.options.overrides) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Terminal colors (from Zed JSON terminal.ansi.* values)
  vim.g.terminal_color_0  = c.t_black
  vim.g.terminal_color_1  = c.t_red
  vim.g.terminal_color_2  = c.t_green
  vim.g.terminal_color_3  = c.t_yellow
  vim.g.terminal_color_4  = c.t_blue
  vim.g.terminal_color_5  = c.t_magenta
  vim.g.terminal_color_6  = c.t_cyan
  vim.g.terminal_color_7  = c.t_white
  vim.g.terminal_color_8  = c.t_br_black
  vim.g.terminal_color_9  = c.t_red
  vim.g.terminal_color_10 = c.t_green
  vim.g.terminal_color_11 = c.t_yellow
  vim.g.terminal_color_12 = c.t_blue
  vim.g.terminal_color_13 = c.t_magenta
  vim.g.terminal_color_14 = c.t_cyan
  vim.g.terminal_color_15 = c.t_br_white
end

return M
