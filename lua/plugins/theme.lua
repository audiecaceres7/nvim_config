-- Gruber darker
-- return { "blazkowolf/gruber-darker.nvim" }

-- Zenbones
-- return {
    --     "zenbones-theme/zenbones.nvim",
    --     -- Optionally install Lush. Allows for more configuration or extending the colorscheme
    --     -- If you don't want to install lush, make sure to set g:zenbones_compat = 1
    --     -- In Vim, compat mode is turned on as Lush only works in Neovim.
    --     dependencies = "rktjmp/lush.nvim",
    --     lazy = false,
    --     priority = 1000,
    --     -- you can set set configuration options here
    --     config = function()
        --         vim.g.zenbones_darken_comments = 45
        --         vim.cmd.colorscheme('zenbones')
        --     end
        -- }

        -- vesper
        return { 
            "datsfilipe/vesper.nvim",
            config = function()
                require('vesper').setup({
                    overrides = {
                        SignColumn = { bg = "#212121" },
                        Normal = { bg = "#212121" },
                        LineNr = { bg = "#212121" },
                        CursorLineNr = { bg = "#272727" },
                        StatusLine = { bg = "#1f1f1f" },
                        StatusLineNc = { bg = "#1f1f1f" }
                    }, -- A dictionary of group names, can be a function returning a dictionary or a table.
                    palette_overrides = {}
                })

                vim.cmd.colorscheme("vesper")
            end
        }
