return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = { "hrsh7th/cmp-nvim-lsp" },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(ev)
                    local o = function(d) return { buffer = ev.buf, desc = d } end
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, o("goto definition"))
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o("code action"))
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o("rename"))
                end,
            })

            vim.diagnostic.config({
                severity_sort = true,
                virtual_text = { spacing = 2 },
                float = { border = "rounded" },
            })

            -- Lua
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = { checkThirdParty = false },
                    },
                },
            })
            vim.lsp.enable("lua_ls")

            local servers = {
                "bashls",
                "clangd",
                "html",
                "cssls",
                "ts_ls",
            }
            for _, server in ipairs(servers) do
                vim.lsp.config(server, {})
                vim.lsp.enable(server)
            end
        end,
    },
    {
        "mason-org/mason.nvim",
        build = ":MasonUpdate",
        config = true,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = { "mason-org/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "bashls",
                    "clangd",
                    "html",
                    "cssls",
                    "ts_ls",
                },
                automatic_enable = false,
            })
        end,
    },
}
