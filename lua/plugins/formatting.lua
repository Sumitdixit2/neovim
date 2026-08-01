return {
    -- ── Tool installer ──────────────────────────────────────────────────────────
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        config = function()
            require("mason-tool-installer").setup({
                ensure_installed = {
                    -- Lua
                    "stylua",
                    -- C / C++
                    "clang-format",
                    -- Python
                    "black",
                    -- JS / TS / HTML / CSS / JSON / YAML / Markdown
                    "prettier",
                    -- Go
                    "goimports",   -- organise imports (replaces gofmt for CI)
                    "gofumpt",     -- stricter gofmt (used by gopls)
                    -- Linters
                    "eslint_d",    -- fast ESLint daemon (used by none-ls / conform)
                },
            })
        end,
    },

    -- ── Formatter ───────────────────────────────────────────────────────────────
    {
        "stevearc/conform.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local conform = require("conform")

            conform.setup({
                formatters_by_ft = {
                    -- Lua
                    lua = { "stylua" },
                    -- C / C++
                    c   = { "clang_format" },
                    cpp = { "clang_format" },
                    -- Python
                    python = { "black" },
                    -- Go — goimports handles imports AND formatting in one pass
                    go = { "goimports", "gofumpt" },
                    -- Web
                    javascript      = { "prettier" },
                    typescript      = { "prettier" },
                    javascriptreact = { "prettier" },
                    typescriptreact = { "prettier" },
                    html            = { "prettier" },
                    css             = { "prettier" },
                    scss            = { "prettier" },
                    json            = { "prettier" },
                    jsonc           = { "prettier" },
                    yaml            = { "prettier" },
                    markdown        = { "prettier" },
                },

                -- Auto-format Go files on save (goimports keeps imports tidy)
                format_on_save = function(bufnr)
                    local ft = vim.bo[bufnr].filetype
                    if ft == "go" then
                        return { timeout_ms = 1000, lsp_format = "fallback" }
                    end
                end,
            })

            -- Manual format keybind — unchanged from your original
            vim.keymap.set({ "n", "v" }, "<leader>gf", function()
                conform.format({ async = true, lsp_format = "fallback" })
            end, { desc = "Format Code" })
        end,
    },
}
