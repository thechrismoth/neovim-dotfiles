require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("n", "<leader>l", "<cmd>LazyGit<CR>", { desc = "Open LazyGit" })

map("n", "s", ":vsplit<CR>", { noremap = true, silent = true, desc = "Vertical split" })
