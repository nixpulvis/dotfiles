-- General keys. Keys for quickfix lists and language servers are with those,
-- and the keys Vim has too are in ~/.vim/plugin/shared.vim.

-- Find files by name in an fzf-lua picker, from the current file's Git root
-- (else the working directory), as CtrlP did.
vim.keymap.set('n', '<C-p>', function()
    require('fzf-lua').files({ cwd = vim.fs.root(0, '.git') })
end, { desc = 'Find files' })
