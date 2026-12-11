-- Plugins, managed by vim-plug. Their settings are in ~/.vim/plugin/shared.vim
-- or in the module that uses them.

-- stdpath('data') is ~/.local/share/nvim on Linux/macOS and
-- %LOCALAPPDATA%\nvim-data on Windows; its site/ dir is on 'runtimepath'.
local plug_path = vim.fn.stdpath('data') .. '/site/autoload/plug.vim'
if vim.fn.empty(vim.fn.glob(plug_path)) ~= 0 then
    print("Install Plug...")
    -- List form runs curl directly (no shell), so it works under cmd.exe too.
    vim.fn.system({ 'curl', '-fLo', plug_path, '--create-dirs',
        'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim' })
    if vim.v.shell_error ~= 0 then
        error("Failed to download vim-plug to " .. plug_path)
    end

    vim.cmd.source(vim.fn.fnameescape(plug_path))
end

local Plug = vim.fn['plug#']
vim.call('plug#begin')

-- The plugins Vim uses too.
vim.cmd.source(vim.fn.fnameescape(vim.fn.expand('~/.vim/plugs.vim')))

Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-vsnip')
Plug('hrsh7th/vim-vsnip')

Plug('benknoble/scribble.vim')
Plug('ibhagwan/fzf-lua')
Plug('jiangmiao/auto-pairs')

vim.call('plug#end')

-- Install missing plugins now, before the rest of the config requires them
-- (e.g. cmp), so a first launch doesn't error. Closes vim-plug's window.
for _, plug in pairs(vim.g.plugs) do
    if vim.fn.isdirectory(plug.dir) == 0 then
        vim.cmd('PlugInstall --sync | close')
        break
    end
end
