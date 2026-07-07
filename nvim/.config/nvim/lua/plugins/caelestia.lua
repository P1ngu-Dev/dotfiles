return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "caelestia",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      local caelestia_theme = require("lualine/themes/caelestia")
      opts.options = opts.options or {}
      opts.options.theme = caelestia_theme
      for k, v in pairs(caelestia_theme.options or {}) do
        opts.options[k] = v
      end
      if caelestia_theme.sections then
        opts.sections = caelestia_theme.sections
      end
      if caelestia_theme.inactive_sections then
        opts.inactive_sections = caelestia_theme.inactive_sections
      end
      if caelestia_theme.tabline then
        opts.tabline = caelestia_theme.tabline
      end
    end,
  },
  {
    "folke/which-key.nvim",
    opts = {
      win = {
        border = "rounded",
        winblend = 15,
      },
    },
  },
  {
    " LazyVim",
    dir = ".",
    config = function()
      vim.opt.winblend = 15
      vim.opt.pumblend = 15

      local C = require("caelestia")

      vim.api.nvim_create_user_command("CaelestiaReload", function()
        C.apply()
      end, { desc = "Reload caelestia colorscheme" })

      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          C.apply()
          pcall(function()
            C.watch()
          end)
        end,
        desc = "Apply caelestia theme and watch for changes on startup",
      })
    end,
  },
}