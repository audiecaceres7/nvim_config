return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        -- Install C and C++ parsers if not already installed
        require('nvim-treesitter').install({ 'c', 'cpp' })

        -- Enable Treesitter highlighting only for C and C++ files
        vim.api.nvim_create_autocmd('FileType', {
            pattern = { 'c', 'cpp' },
            callback = function() vim.treesitter.start() end,
        })
    end,
}

