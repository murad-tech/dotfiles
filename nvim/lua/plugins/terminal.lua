local gh = require('utils').gh

-- terminal panel at the bottom (Alt+F12)
vim.pack.add { gh 'akinsho/toggleterm.nvim' }

require('toggleterm').setup({
    open_mapping = [[<C-\>]], -- toggle the panel
    direction = 'horizontal',
    size = 15,
    hide_numbers = true,
})

-- Terminal buffers: drop the usual HUD, they're full of command output
vim.api.nvim_create_autocmd('TermOpen', {
    group = vim.api.nvim_create_augroup('toggleterm-tidy', { clear = true }),
    callback = function()
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        vim.opt_local.signcolumn = 'no'
    end,
})
