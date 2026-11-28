require("lazy").setup({
    { import = "plugins" },
    { dir = vim.fn.expand("~/Projects/wikid.nvim"), cmd = { "Wikid", "WikidToggle" } },

    install = { colorscheme = { "camellia" } },
    lockfile = false,
})
