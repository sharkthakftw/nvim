return {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    init = function()
        vim.g.nvim_surround_no_visual_mappings = true
    end,
    config = function()
        vim.keymap.set("x", "S", "<Plug>(nvim-surround-visual)", {
            desc = "Surround selection",
        })
    end,
}
