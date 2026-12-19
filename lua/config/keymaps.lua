vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.opt.guicursor = "i:block"
vim.g.netrw_liststyle = 1
vim.opt.cursorline = true

vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.signcolumn = "yes:2"
vim.opt.hlsearch = false

-- Make current file executable
vim.keymap.set("n", "<leader>xx", function()
    vim.fn.system({ "chmod", "+x", vim.fn.expand("%:p") })
    print("File marked as executable")
end, { desc = "Make file executable" })

-- Buffer navigation
vim.keymap.set("n", "<C-a>n", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<C-a>p", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Split navigation
vim.opt.splitright = true
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower split" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

-- LSP Navigation
vim.keymap.set("n", "<leader>d", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" })
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Find references" })

-- LSP Information
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show documentation" })
vim.keymap.set("n", "<leader>rr", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })

-- Diagnostics
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Disable lsp
vim.keymap.set("n", "<leader>ld", function()
    vim.diagnostic.enable(false, { bufnr = 0 })
end, { desc = "Disable diagnostics" })

-- Resize current split to 80% of window height
vim.keymap.set("n", "<C-e>", function()
    vim.cmd("resize " .. math.floor(vim.o.lines * 0.7))
end, { desc = "Maximize pane to 80%" })

-- C: use the project's build.sh
vim.api.nvim_create_autocmd("FileType", {
    pattern = "c",
    callback = function()
        vim.opt_local.makeprg = "./build.sh"
    end,
})

vim.keymap.set("n", "<leader>b", function()
    vim.cmd("botright 20split | terminal ./build.sh")
    vim.wo.number = true
    vim.wo.relativenumber = false
end, { desc = "Build project" })


-- terminal stuff

vim.api.nvim_set_hl(0, "TerminalStatusLine", {
    bg = "#1f1f1f",
    fg = "#cccccc",
})

local shell_buf = nil
local shell_win = nil

local function toggle_shell()
    if shell_win and vim.api.nvim_win_is_valid(shell_win) then
        vim.api.nvim_win_close(shell_win, false)
        shell_win = nil
        return
    end

    if not shell_buf or not vim.api.nvim_buf_is_valid(shell_buf) then
        shell_buf = vim.api.nvim_create_buf(false, true)

        vim.api.nvim_buf_call(shell_buf, function()
            vim.fn.termopen(vim.o.shell)
        end)
    end

    vim.cmd("botright 10split")
    shell_win = vim.api.nvim_get_current_win()

    vim.api.nvim_win_set_buf(shell_win, shell_buf)

    -- Remove window borders/padding
    vim.api.nvim_set_option_value("winhighlight", "StatusLine:TerminalStatusLine,StatusLineNC:TerminalStatusLine", {
        win = shell_win
    })

    vim.api.nvim_set_option_value("number", false, { win = shell_win })
    vim.api.nvim_set_option_value("relativenumber", false, { win = shell_win })

    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>t", toggle_shell, {
    desc = "Toggle shell"
})

vim.keymap.set("t", "<leader>t", function()
    vim.api.nvim_feedkeys(
        vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true),
        "n",
        false
    )
    vim.schedule(toggle_shell)
end, {
desc = "Toggle shell"
})
