return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        signs = {
            add          = { text = "▎" },
            change       = { text = "▎" },
            delete       = { text = "" },
            topdelete    = { text = "" },
            changedelete = { text = "▎" },
            untracked    = { text = "┆" },
        },
        current_line_blame = false,
        on_attach = function(bufnr)
            local gs = require("gitsigns")
            local function m(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            m("n", "]h", function() gs.nav_hunk("next") end, "next hunk")
            m("n", "[h", function() gs.nav_hunk("prev") end, "prev hunk")

            m("n", "<leader>hs", gs.stage_hunk, "stage hunk")
            m("n", "<leader>hr", gs.reset_hunk, "reset hunk")
            m("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "stage selection")
            m("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "reset selection")
            m("n", "<leader>hS", gs.stage_buffer, "stage buffer")
            m("n", "<leader>hR", gs.reset_buffer, "reset buffer")

            m("n", "<leader>hp", gs.preview_hunk, "preview hunk")
            m("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "blame line")
            m("n", "<leader>hB", gs.toggle_current_line_blame, "toggle inline blame")
            m("n", "<leader>hd", gs.diffthis, "diff against index")
        end,
    },
}
