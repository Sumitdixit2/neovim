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
            },
            automatic_enable = true,
        })

        local capabilities = vim.lsp.protocol.make_client_capabilities()

        -- Lua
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

        -- JSON
        vim.lsp.config("jsonls", {
            capabilities = capabilities,
            settings = {
                json = {
                    schemas = require("schemastore").json.schemas(),
                    validate = { enable = true },
                },
            },
        })

        -- Other servers
        local servers = {
            "clangd",
            "pyright",
            "ts_ls",
            "html",
            "cssls",
        }

        for _, server in ipairs(servers) do
            vim.lsp.config(server, {
                capabilities = capabilities,
            })
        end

        -- Enable all servers
        vim.lsp.enable("lua_ls")
        vim.lsp.enable("jsonls")

        for _, server in ipairs(servers) do
            vim.lsp.enable(server)
        end

        -- LspAttach
        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(event)
                local client =
                    vim.lsp.get_client_by_id(event.data.client_id)

                vim.keymap.set(
                    "n",
                    "K",
                    vim.lsp.buf.hover,
                    {
                        buffer = event.buf,
                        desc = "Hover Docs",
                    }
                )

                if client
                    and client.server_capabilities.inlayHintProvider
                then
                    vim.lsp.inlay_hint.enable(
                        true,
                        { bufnr = event.buf }
                    )
                end
            end,
        })
    end,
}
