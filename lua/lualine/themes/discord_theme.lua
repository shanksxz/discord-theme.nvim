-- discord-theme.nvim — lualine theme
-- Usage: require('lualine').setup({ options = { theme = 'discord_theme' } })
-- Works for both "discord-theme" and "discord-theme-onyx" variants

local palette = require("discord_theme.palette")

-- Detect active variant
local variant = "dark"
if vim.g.colors_name == "discord-theme-onyx" then
  variant = "onyx"
end
local c = palette.get(variant)

local discord = {}

discord.normal = {
  a = { bg = c.border_focused, fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.insert = {
  a = { bg = c.git_add,        fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.visual = {
  a = { bg = c.syn_type,       fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.replace = {
  a = { bg = c.error,          fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.command = {
  a = { bg = c.syn_enum,       fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.terminal = {
  a = { bg = c.syn_keyword,    fg = c.bg,         gui = "bold" },
  b = { bg = c.bg_hover,       fg = c.fg_muted },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

discord.inactive = {
  a = { bg = c.bg,             fg = c.fg_placeholder, gui = "bold" },
  b = { bg = c.bg,             fg = c.fg_placeholder },
  c = { bg = c.bg,             fg = c.fg_placeholder },
}

return discord
