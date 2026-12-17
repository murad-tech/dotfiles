local gh = require('utils').gh

-- Local History — every save is a restore point
vim.pack.add { gh 'mbbill/undotree' }

-- <leader>ul = [U]ndo tree ([L]ocal history)
vim.keymap.set('n', '<leader>ul', ':UndotreeToggle<CR>', { desc = 'Undo tree', silent = true })
