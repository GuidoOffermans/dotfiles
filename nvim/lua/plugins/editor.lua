require("nvim-autopairs").setup { map_cr = false } -- <CR> is mapped in lsp.lua to also accept completions

-- <C-h/j/k/l> move between splits
for key, dir in pairs { h = "left", j = "down", k = "up", l = "right" } do
  vim.keymap.set("n", "<C-" .. key .. ">", "<C-w>" .. key, { desc = "Go to " .. dir .. " window" })
end

-- oil: edit directories like buffers, also replaces netrw (`nvim .`, `:e dir`)
require("oil").setup {
  view_options = { show_hidden = true },
}
vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })
