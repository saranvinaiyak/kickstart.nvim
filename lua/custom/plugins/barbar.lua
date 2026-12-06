-- barbar.nvim: tabline with reorderable, clickable buffer tabs.
-- Optional deps (nvim-web-devicons, gitsigns) are installed elsewhere.
vim.g.barbar_auto_setup = false -- we call setup() explicitly below

vim.pack.add {
  { src = 'https://github.com/romgrk/barbar.nvim', version = vim.version.range '^1.0.0' },
}

require('barbar').setup {
  animation = true,
  insert_at_end = false,
  icons = { preset = 'default' },
}

local map = vim.keymap.set
local function bmap(lhs, rhs, desc) map('n', lhs, '<Cmd>' .. rhs .. '<CR>', { silent = true, desc = desc }) end

-- Move to previous/next
bmap('<A-,>', 'BufferPrevious', 'Buffer previous')
bmap('<A-.>', 'BufferNext', 'Buffer next')

-- Re-order to previous/next
bmap('<A-<>', 'BufferMovePrevious', 'Buffer move previous')
bmap('<A->>', 'BufferMoveNext', 'Buffer move next')

-- Goto buffer in position...
for i = 1, 9 do
  bmap('<A-' .. i .. '>', 'BufferGoto ' .. i, 'Buffer goto ' .. i)
end
bmap('<A-0>', 'BufferLast', 'Buffer last')

-- Pin / close
bmap('<A-p>', 'BufferPin', 'Buffer pin/unpin')
bmap('<A-c>', 'BufferClose', 'Buffer close')

-- Magic buffer-picking mode
bmap('<C-p>', 'BufferPick', 'Buffer pick')
bmap('<C-S-p>', 'BufferPickDelete', 'Buffer pick & delete')

-- Sort automatically by...
bmap('<leader>bb', 'BufferOrderByBufferNumber', '[B]uffer sort by [b]uffer number')
bmap('<leader>bn', 'BufferOrderByName', '[B]uffer sort by [n]ame')
bmap('<leader>bd', 'BufferOrderByDirectory', '[B]uffer sort by [d]irectory')
bmap('<leader>bl', 'BufferOrderByLanguage', '[B]uffer sort by [l]anguage')
bmap('<leader>bw', 'BufferOrderByWindowNumber', '[B]uffer sort by [w]indow number')
