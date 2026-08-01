return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        "mason-org/mason.nvim",
        "neovim/nvim-lspconfig",
        "b0o/SchemaStore.nvim",
    },

    config = function()
        require("mason").setup()

        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "clangd",
                "pyright",
                "ts_ls",
                "html",
                "cssls",
                "jsonls",
                "gopls",
                "eslint",
            },
            automatic_enable = true,
        })

        -- Use blink.cmp capabilities so the completion engine gets all LSP features
        -- (snippetSupport, itemDefaults, additionalTextEdits, etc.)
        local capabilities = require("blink.cmp").get_lsp_capabilities()

        -- ── Lua ─────────────────────────────────────────────────────────────────
        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim", "require" },
                    },
                    workspace = {
                        checkThirdParty = false,
                    },
                    telemetry = {
                        enable = false,
                    },
                },
            },
        })

        -- ── JSON ─────────────────────────────────────────────────────────────────
        vim.lsp.config("jsonls", {
            capabilities = capabilities,
            settings = {
                json = {
                    schemas = require("schemastore").json.schemas(),
                    validate = { enable = true },
                },
            },
        })

        -- ── Go (gopls) ───────────────────────────────────────────────────────────
        vim.lsp.config("gopls", {
            capabilities = capabilities,
            cmd = { "gopls" },
            filetypes = { "go", "gomod", "gowork", "gotmpl" },
            root_markers = { "go.work", "go.mod", ".git" },
            settings = {
                gopls = {
                    -- Analyses
                    analyses = {
                        unusedparams  = true,
                        shadow        = true,
                        unusedwrite   = true,
                        useany        = true,
                    },
                    staticcheck        = true,
                    gofumpt            = true,      -- stricter gofmt
                    usePlaceholders    = true,      -- fill in function arguments
                    completeUnimported = true,      -- auto-import on completion
                    -- Hints (inline type info)
                    hints = {
                        assignVariableTypes    = true,
                        compositeLiteralFields = true,
                        compositeLiteralTypes  = true,
                        constantValues         = true,
                        functionTypeParameters = true,
                        parameterNames         = true,
                        rangeVariableTypes     = true,
                    },
                    -- Semantic tokens for richer highlighting
                    semanticTokens = true,
                },
            },
        })

        -- ── TypeScript / JavaScript (ts_ls) ─────────────────────────────────────
        vim.lsp.config("ts_ls", {
            capabilities = capabilities,
            settings = {
                typescript = {
                    inlayHints = {
                        includeInlayParameterNameHints         = "all",
                        includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                        includeInlayFunctionParameterTypeHints = true,
                        includeInlayVariableTypeHints          = true,
                        includeInlayPropertyDeclarationTypeHints = true,
                        includeInlayFunctionLikeReturnTypeHints = true,
                        includeInlayEnumMemberValueHints       = true,
                    },
                },
                javascript = {
                    inlayHints = {
                        includeInlayParameterNameHints         = "all",
                        includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                        includeInlayFunctionParameterTypeHints = true,
                        includeInlayVariableTypeHints          = true,
                        includeInlayPropertyDeclarationTypeHints = true,
                        includeInlayFunctionLikeReturnTypeHints = true,
                        includeInlayEnumMemberValueHints       = true,
                    },
                },
            },
        })

        -- ── ESLint ───────────────────────────────────────────────────────────────
        vim.lsp.config("eslint", {
            capabilities = capabilities,
            -- Auto-fix on save when ESLint is attached
            on_attach = function(_, bufnr)
                vim.api.nvim_create_autocmd("BufWritePre", {
                    buffer  = bufnr,
                    command = "EslintFixAll",
                })
            end,
        })

        -- ── Other servers (passthrough) ──────────────────────────────────────────
        local servers = { "clangd", "pyright", "html", "cssls" }
        for _, server in ipairs(servers) do
            vim.lsp.config(server, { capabilities = capabilities })
        end

        -- ── Enable all servers ───────────────────────────────────────────────────
        local all_servers = {
            "lua_ls",
            "jsonls",
            "gopls",
            "ts_ls",
            "eslint",
            "clangd",
            "pyright",
            "html",
            "cssls",
        }
        for _, server in ipairs(all_servers) do
            vim.lsp.enable(server)
        end

        -- ── LspAttach — common keymaps & inlay hints ─────────────────────────────
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local client = vim.lsp.get_client_by_id(event.data.client_id)

                -- Hover docs (K)
                vim.keymap.set("n", "K", vim.lsp.buf.hover, {
                    buffer = event.buf,
                    desc   = "Hover Docs",
                })

                -- Enable inlay hints when the server supports them
                if client and client.server_capabilities.inlayHintProvider then
                    vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
                end
            end,
        })
    end,
}
