return {
  'folke/tokyonight.nvim',
  lazy = false, -- make sure we load this during startup if it is your main colorscheme
  priority = 1000, -- make sure to load this before all the other start plugins
  config = function()
    require('tokyonight').setup {
      styles = {
        comments = { italic = false },
        keywords = { italic = false },
      },
      on_highlights = function(hl, c)
        hl.MCursor = { bg = c.magenta2, fg = c.black, bold = true }
      end,
    }

    vim.cmd.colorscheme 'tokyonight-night'
  end,
}
