return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false, 

  config = function()
    local ok, configs = pcall(require, "nvim-treesitter.configs")
    if not ok then return end

    configs.setup({
      auto_install = true,
      ensure_installed = {
        "bash",
        "lua",
        "c",
        "cpp",
        "python",
        "javascript",
        "html",
        "css",
        "markdown",
        "markdown_inline",
        "query",     
        "vim",       
        "vimdoc",    
      },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}

