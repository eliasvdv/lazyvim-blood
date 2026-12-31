-- LazyVim spec for Blood: { "eliasvdv/lazyvim-blood", import = "blood.lazyvim" }
return {
  recommended = function()
    return LazyVim.extras.wants({
      ft = "blood",
      root = { "workspace.blood", "package.blood" },
    })
  end,

  -- Filetype, indentation, comments and tree-sitter queries
  { "eliasvdv/lazyvim-blood", lazy = false },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- nvim-treesitter doesn't ship this parser, so register it whenever it reloads its list
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").blood = {
            install_info = {
              url = "https://github.com/anomalyco/tree-sitter-blood",
              revision = "53868306130cb4039580b2d12bf9d57684f93ab8",
            },
          }
        end,
      })
      opts.ensure_installed = opts.ensure_installed or {}
      table.insert(opts.ensure_installed, "blood")
    end,
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        blood = {
          mason = false, -- comes with the Blood compiler
          cmd = { "blood", "lsp" },
          filetypes = { "blood" },
          root_dir = function(bufnr, on_dir)
            local name = vim.api.nvim_buf_get_name(bufnr)
            local root = vim.fs.root(name, "workspace.blood") or vim.fs.root(name, "package.blood")
            if root then
              on_dir(root)
            end
          end,
        },
      },
    },
  },

  {
    "nvim-mini/mini.icons",
    optional = true,
    opts = {
      extension = { blood = { glyph = "\u{f043}", hl = "MiniIconsRed" } },
      filetype = { blood = { glyph = "\u{f043}", hl = "MiniIconsRed" } },
    },
  },
}
