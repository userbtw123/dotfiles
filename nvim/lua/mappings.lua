require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })

map("n", "<leader>e", "<cmd> NvimTreeToggle <cr>")

map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "LSP code action" })

map("n", "gd", vim.lsp.buf.definition, { desc = "LSP definition" })

map("n", "<leader>ds", vim.diagnostic.open_float, { desc = "LSP diagnostic" })

map("n", "<leader>ra", vim.lsp.buf.rename, { desc = "LSP rename" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
