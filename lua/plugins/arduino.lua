return {
    "yuukiflow/Arduino-Nvim",
    ft = "arduino",
    opts = {
        port = "/dev/ttyUSB0",
        enabled = false,
    },
    dependencies = {
        "nvim-telescope/telescope.nvim",
        "neovim/nvim-lspconfig",
    },
}
