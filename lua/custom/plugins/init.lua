-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

-- Iterate over all Lua files in the plugins directory and load them.
-- `vim.fs.dir()` iteration order is unspecified and must not be relied upon.
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'custom', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if (type == 'file' or type == 'link') and file_name:match '%.lua$' and file_name ~= 'init.lua' then
    local module = file_name:gsub('%.lua$', '')
    require('custom.plugins.' .. module)
  end
end

-- [[ essential-term.nvim: multi-session terminal ]]
vim.pack.add {
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/wr9dg17/essential-term.nvim',
}

require('essential-term').setup {
  shell = vim.o.shell,
  size = 30,
  display_mode = 'horizontal', -- "horizontal" | "vertical" | "float"
  sidebar_width = 22,
  border = 'rounded',
  close_on_exit = true,
  start_in_insert = true,
  escape_key = false, -- disabled so the existing <Esc><Esc> terminal-mode map in init.lua keeps working
  colors = { bg = nil, fg = nil },
}

local map = vim.keymap.set
map({ 'n', 't' }, '<C-\\>', '<cmd>EssentialTermToggle<cr>', { desc = 'Toggle terminal' })
map('n', '<leader>tt', '<cmd>EssentialTermToggle<cr>', { desc = '[T]oggle [T]erminal' })
map('n', '<leader>tn', '<cmd>EssentialTermNew<cr>', { desc = '[T]erminal [N]ew' })
map('n', '<leader>tx', '<cmd>EssentialTermClose<cr>', { desc = '[T]erminal close' })
map('n', '<leader>tr', '<cmd>EssentialTermRename<cr>', { desc = '[T]erminal [R]ename' })
map('t', '<C-h>', '<cmd>EssentialTermPrev<cr>', { desc = 'Prev terminal session' })
map('t', '<C-l>', '<cmd>EssentialTermNext<cr>', { desc = 'Next terminal session' })
for i = 1, 3 do
  map('n', '<leader>t' .. i, '<cmd>EssentialTermGotoIndex ' .. i .. '<cr>', { desc = 'Terminal ' .. i })
end
