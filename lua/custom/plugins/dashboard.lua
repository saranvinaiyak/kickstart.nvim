-- dashboard-nvim: startup screen (hyper theme). Opens on UIEnter when nvim starts with no file.
-- Icons come from nvim-web-devicons (installed in devicons.lua).
vim.pack.add {
  { src = 'https://github.com/nvimdev/dashboard-nvim' },
}

-- The dashboard centers each header line on its own, so ragged ASCII art shears.
-- Right-pad every line to the widest one to keep the block aligned.
local function pad_lines(lines)
  local width = 0
  for _, l in ipairs(lines) do
    width = math.max(width, vim.fn.strdisplaywidth(l))
  end
  return vim.tbl_map(function(l) return l .. string.rep(' ', width - vim.fn.strdisplaywidth(l)) end, lines)
end

-- Shortcut keys are buffer-local to the dashboard. `g` is avoided so `gg` isn't delayed.
require('dashboard').setup {
  theme = 'hyper',
  config = {
    header = pad_lines(vim.split(
      [[

 _    _ _    _____
| |  | (_)  / ____|
| |__| |_  | (___   __ _ _ __ __ _ _ __
|  __  | |   \___ \ / _` | '__/ _` | '_ \
| |  | | |   ____) | (_| | | | (_| | | | |
|_|  |_|_|  |_____/ \__,_|_|  \__,_|_| |_|

]],
      '\n'
    )),
    shortcut = {
      { icon = ' ', desc = 'New file', group = 'DashboardShortCut', key = 'n', action = 'enew | startinsert' },
      { icon = ' ', desc = 'Find file', group = 'DashboardShortCut', key = 'f', action = 'Telescope find_files' },
      { icon = ' ', desc = 'Grep text', group = 'DashboardShortCut', key = 'w', action = 'Telescope live_grep' },
      { icon = ' ', desc = 'Config', group = 'DashboardShortCut', key = 'c', action = 'edit $MYVIMRC' },
      { icon = ' ', desc = 'Update plugins', group = 'DashboardShortCut', key = 'u', action = 'lua vim.pack.update()' },
      { icon = ' ', desc = 'Quit', group = 'DashboardShortCut', key = 'q', action = 'qa' },
    },
    -- The plugin count only understands lazy.nvim/strive, so it's meaningless with vim.pack.
    packages = { enable = false },
  },
}

vim.keymap.set('n', '<leader>ba', '<Cmd>Dashboard<CR>', { silent = true, desc = '[B]uffer [a] dashboard' })
