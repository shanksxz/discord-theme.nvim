# discord-theme.nvim

Neovim colorscheme ported from [zangetsu02/zed-discord-theme](https://github.com/zangetsu02/zed-discord-theme).  
Two variants, colors sourced directly from the original Zed JSON files.

![preview](assets/260506_18h24m06s_screenshot.png)

## Variants

| Variant | `:colorscheme` | Background |
|---------|---------------|------------|
| Discord Dark  | `discord`       | `#1a1a1e` editor / `#121214` panels |
| Discord Onyx  | `discord-onyx`  | `#070709` editor / `#000000` panels |

## Installation

### lazy.nvim
```lua
{
  "shanksxz/discord-theme.nvim",
  priority = 1000,
  config = function()
    require("discord_theme").setup({
      variant = "dark",      -- "dark" or "onyx"
      integrations = true,
      overrides = {},
    })
    vim.cmd.colorscheme("discord")
    -- or: vim.cmd.colorscheme("discord-onyx")
  end,
}
```

### Manual
Place the repo into your `~/.config/nvim/` (or add to `runtimepath`), then:
```lua
vim.cmd.colorscheme("discord")
```

## lualine
```lua
require("lualine").setup({
  options = { theme = "discord_theme" },
})
```

## Overrides
```lua
require("discord_theme").setup({
  overrides = {
    Normal      = { bg = "#000000" },
    Comment     = { italic = false },
    CursorLine  = { bg = "#2a2a2f" },
  },
})
```

## Color Reference

All colors taken directly from the Zed theme JSON.

### Syntax
| Token      | Hex       |
|------------|-----------|
| keyword    | `#4d9375` |
| function   | `#80a665` |
| string     | `#c98a7d` |
| number     | `#4c9a91` |
| type       | `#5d99a9` |
| constant   | `#c99076` |
| variable   | `#bd976a` |
| property   | `#b8a965` |
| operator   | `#cb7676` |
| comment    | `#758575` |
| enum       | `#e6cc77` |
| str.escape | `#e6cc77` |
| str.regex  | `#c4704f` |

### UI
| Role           | Hex       |
|----------------|-----------|
| accent / link  | `#5197ed` |
| error          | `#cb7676` |
| warning        | `#e6cc77` |
| info           | `#6394bf` |
| hint           | `#628b80` |
| git add        | `#4d9375` |
| git delete     | `#cb7676` |
| git modify     | `#6394bf` |

## More Previews

<details>
<summary>Click to expand</summary>

![preview-1](assets/260506_18h23m13s_screenshot.png)

![preview-2](assets/260506_18h23m35s_screenshot.png)

</details>

## Credits

- Original Zed theme by [zangetsu02](https://github.com/zangetsu02/zed-discord-theme) — MIT License
- Neovim port by [shanksxz](https://github.com/shanksxz)

## License

MIT
