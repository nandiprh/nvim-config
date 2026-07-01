local map = vim.keymap.set

vim.schedule(function()
    local builtin = require("telescope.builtin")
    map("n", "<leader>ff", builtin.find_files)
    map("n", "<leader>fg", builtin.live_grep)
    map("n", "<leader>fb", builtin.buffers)
    map("n", "<leader>fh", builtin.help_tags)
end)

-- better window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- clear search highlight
map("n", "<Esc>", ":nohlsearch<CR>")

-- save and quit
map("n", "<leader>w", ":w<CR>")
map("n", "<leader>q", ":q<CR>")

-- code runner

map("n", "<leader>r", ":w<CR>:!run %<CR>")

-- code runner

vim.api.nvim_create_autocmd("FileType", {
  pattern = "c",
  callback = function()
    map("n", "<leader>r", ":w<CR>:split | terminal clang % -o /tmp/out && /tmp/out; exit<CR>i")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()
    map("n", "<leader>r", ":w<CR>:split | terminal clang++ % -o /tmp/out && /tmp/out; exit<CR>i")
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    map("n", "<leader>r", ":w<CR>:!python %<CR>")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "haskell",
  callback = function()
    map("n", "<leader>r", ":w<CR>:!runghc %<CR>")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function()
    map("n", "<leader>r", ":w<CR>:split | terminal cargo run<CR>i")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "rust",
  callback = function()
    map("n", "<leader>r", ":w<CR>:split | terminal rustc % -o /tmp/out && /tmp/out; exit<CR>i")
  end,
})
