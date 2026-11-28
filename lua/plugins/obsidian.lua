return {
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    lazy = true,
    ft = "markdown",
    cmd = "Obsidian",
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    opts = {
        legacy_commands = false,
        workspaces = {
            { name = "obsidian", path = "~/Obsidian" },
        },
        ui = { enable = false },
        frontmatter = { enabled = false },
        attachments = { folder = "Attachments" },

        hl_groups = {
            ObsidianTodo = { bold = true, fg = "#d37838" },
            ObsidianDone = { bold = true, fg = "#4993c6" },
            ObsidianRightArrow = { bold = true, fg = "#d37838" },
            ObsidianTilde = { bold = true, fg = "#c75465" },
            ObsidianImportant = { bold = true, fg = "#d04a3b" },
            ObsidianBullet = { bold = true, fg = "#4993c6" },
            ObsidianRefText = { underline = true, fg = "#8f63cc" },
            ObsidianExtLinkIcon = { fg = "#8f63cc" },
            ObsidianTag = { italic = true, fg = "#4993c6" },
            ObsidianBlockID = { italic = true, fg = "#4993c6" },
            ObsidianHighlightText = { bg = "#cbb6a0" },
        },
    },
}
