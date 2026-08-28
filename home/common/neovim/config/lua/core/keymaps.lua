local keymap = vim.keymap.set

vim.g.mapleader = " "

keymap("n", "<leader>x", "<cmd>noh<CR>")
keymap("n", "<leader>,", "<cmd>w<CR>")
keymap("n", "<C-S>", ":%s/")

-- better indenting
keymap("v", "<", "<gv")
keymap("v", ">", ">gv")

-- buffers
keymap("n", "]b", "<cmd>bnext<CR>")
keymap("n", "[b", "<cmd>bprevious<CR>")

-- window
keymap("n", "<leader>wv", "<cmd>vs<CR>")
keymap("n", "<leader>ws", "<cmd>sp<CR>")
keymap("n", "<leader>wl", "<C-w>l")
keymap("n", "<leader>wh", "<C-w>h")
keymap("n", "<leader>wk", "<C-w>k")
keymap("n", "<leader>wj", "<C-w>j")
keymap("n", "<leader>wH", "<C-w>H")
keymap("n", "<leader>wL", "<C-w>L")
keymap("n", "<leader>wq", "<cmd>confirm q<CR>")

-- lazy
keymap("n", "<leader>L", "<cmd>Lazy<CR>")
