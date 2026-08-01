return {
    "nvim-treesitter/nvim-treesitter",
    build  = ":TSUpdate",
    lazy   = false,

    config = function()
        local ok, configs = pcall(require, "nvim-treesitter.configs")
        if not ok then return end

        configs.setup({
            auto_install   = true,
            ensure_installed = {
                -- Web
                "html",
                "css",
                "javascript",
                "typescript",
                "tsx",
                "json",
                "yaml",

                -- Go
                "go",
                "gomod",
                "gosum",

                -- Systems / scripting
                "c",
                "cpp",
                "python",
                "bash",

                -- Neovim / docs
                "lua",
                "vim",
                "vimdoc",
                "query",
                "markdown",
                "markdown_inline",
            },
            highlight = { enable = true },
            indent    = { enable = true },
        })
    end,
}
