return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
        local telescope = require("telescope")
        local builtin = require("telescope.builtin")

        telescope.setup({})

        vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find files" })
        vim.keymap.set("n", "<leader>pg", builtin.live_grep, { desc = "Live grep" })
        vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Find buffers" })
        vim.keymap.set("n", "<leader>ph", builtin.help_tags, { desc = "Help tags" })

        -- Neovim config directory
        vim.keymap.set("n", "<leader>en", function()
            builtin.find_files({
                cwd = vim.fn.stdpath("config"),
                prompt_title = "Neovim Config",
                hidden = true,
            })
        end, { desc = "Explore Neovim config" })
    end
}
