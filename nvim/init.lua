-- require config
require("config.lazy")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- load snippet and map tab
require("luasnip.loaders.from_lua").load({ paths = "~/.config/nvim/lua/snippets/" })
vim.cmd[[imap <silent><expr> <Tab> luasnip#expand_or_jumpable() ? '<Plug>luasnip-expand-or-jump' : '<Tab>']]
vim.cmd[[nnoremap <leader>lse :e ~/.config/nvim/lua/snippets/tex.lua<CR>]]
vim.cmd[[nnoremap <leader>ll :VimtexCompile<CR>]]
vim.cmd[[nnoremap <leader>p :bprevious<CR>]]
vim.cmd[[nnoremap <leader>n :bnext<CR>]]
vim.cmd[[nnoremap <leader>t :NvimTreeToggle<CR>]]
vim.cmd[[let g:tex_conceal='abdmg']]
vim.cmd[[set tabstop=4 softtabstop=4 shiftwidth=4 expandtab smarttab autoindent]]
vim.cmd[[set incsearch ignorecase smartcase hlsearch]]
vim.cmd[[set relativenumber]]
