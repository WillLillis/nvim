return {
    src = "https://github.com/dmtrKovalenko/fff.nvim",
    version = "v0.11.0",
    deps = {
        "https://github.com/folke/snacks.nvim",
    },
    config = function()
        require("snacks").setup({
            image = { enabled = true },
        })
        require("fff").setup({})
        vim.keymap.set("n", "<leader>ff", function()
            require("fff").find_files()
        end, { desc = "Toggle FFF" })
    end,
}
