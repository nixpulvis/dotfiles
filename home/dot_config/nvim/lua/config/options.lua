-- The color scheme and the options only Nvim has. The options Vim has too are
-- in ~/.vim/plugin/shared.vim.

-- Syntax color scheme, shared with Vim from ~/.vim. It uses the terminal's
-- own colors, so it needs termguicolors off. Adding ~/.vim also loads its
-- plugin/shared.vim, after this config and with the other plugins.
vim.opt.runtimepath:append({ vim.fn.expand('~/.vim'), vim.fn.expand('~/.vim/after') })
-- 'background' is left unset so Nvim takes it from the terminal's background
-- color, which it asks for at startup and applies from any later answer. Ask
-- again on focus to catch a light/dark switch made while away; changing
-- 'background' reloads the scheme. nvim_ui_send is new in Nvim 0.12. Before
-- it, the server's stderr is the terminal (its stdout talks to the TUI).
local send_to_terminal = vim.api.nvim_ui_send or function(data)
    vim.api.nvim_chan_send(vim.v.stderr, data)
end
vim.api.nvim_create_autocmd('FocusGained', {
    callback = function() send_to_terminal('\027]11;?\007') end,
})
vim.opt.termguicolors = false
vim.cmd.colorscheme('nixpulvis')

-- How long the cursor rests before CursorHold, which highlights the uses of
-- the symbol under it (config.lsp.navigation). The default is 4000 ms. It also
-- sets how soon the swap file is written.
vim.opt.updatetime = 250
