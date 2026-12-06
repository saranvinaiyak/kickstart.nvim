-- Add indentation guides even on blank lines

-- Enable `lukas-reineke/indent-blankline.nvim`
-- See `:help ibl`
vim.pack.add { 'https://github.com/lukas-reineke/indent-blankline.nvim' }
-- Skip the dashboard: its centering whitespace would otherwise draw indent guides (blue lines).
require('ibl').setup { exclude = { filetypes = { 'dashboard' } } }
