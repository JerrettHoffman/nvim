return { {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ':TSUpdate',
  main = 'nvim-treesitter.configs',
  opts = {
    indent = { enable = true },
    highlight = { enable = true },
    folds = { enable = true },
    ensure_installed = {
      "bash",
      "typescript",
      "lua",
      "luadoc",
      "gdscript",
      "python",
      "toml",
      "json",
      "markdown",
      "go",
    },
    auto_install = true,
  },
} }
