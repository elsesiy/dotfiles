-- removed stock mappings from https://github.com/NvChad/NvChad/blob/v2.5/lua/nvchad/mappings.lua
local map = vim.keymap.set

map("i", "<C-b>", "<ESC>^i", { desc = "move beginning of line" })
map("i", "<C-e>", "<End>", { desc = "move end of line" })
map("i", "<C-h>", "<Left>", { desc = "move left" })
map("i", "<C-l>", "<Right>", { desc = "move right" })
map("i", "<C-j>", "<Down>", { desc = "move down" })
map("i", "<C-k>", "<Up>", { desc = "move up" })

map("n", "<C-h>", "<C-w>h", { desc = "switch window left" })
map("n", "<C-l>", "<C-w>l", { desc = "switch window right" })
map("n", "<C-j>", "<C-w>j", { desc = "switch window down" })
map("n", "<C-k>", "<C-w>k", { desc = "switch window up" })

-- <C-l> moves windows, so <Esc> also clears multicursors
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
map("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "clear highlights and multicursors" })

-- global lsp mappings
map("n", "<leader>dq", vim.diagnostic.setloclist, { desc = "LSP diagnostic loclist" })

map("n", "<leader>b", "<cmd>enew<CR>", { desc = "buffer new" })

-- whichkey
map("n", "<leader>wK", "<cmd>WhichKey <CR>", { desc = "whichkey all keymaps" })

map(
  "n",
  "<leader>wk",
  function() vim.cmd("WhichKey " .. vim.fn.input("WhichKey: ")) end,
  { desc = "whichkey query lookup" }
)

----- normal mode -----
map("n", "<C-d>", "<C-d>zz", { desc = "center down" })
map("n", "<C-u>", "<C-u>zz", { desc = "center up" })
map("n", "n", "nzzzv", { desc = "center forward search" })
map("n", "N", "Nzzzv", { desc = "center backward search" })
map("n", "<Leader>Y", '"+Y', { noremap = true })
map("n", "<Leader>y", '"+y')
map("n", "<Leader>d", '"_d')
map("n", "<leader>sx", "yy2o<ESC>kpV:!/bin/bash<CR>", { desc = "execute command in shell and print output to buffer" })
map("n", "`", ":cd %:h<CR>", { desc = "set cwd to folder for open file" })
map("n", "<tab>", ":bn<CR>", { desc = "Show next buffer", noremap = true })
map("n", "<S-tab>", ":bp<CR>", { desc = "Show previous buffer", noremap = true })

-- custom fugitive mappings
map("n", "<leader>ga", ":G add --all<CR>", { desc = "Git add all" })
map("n", "<leader>gr", ":G reset HEAD~1<CR>", { desc = "Soft reset by one commit" })
map("n", "<leader>gR", ":G reset HEAD~", { desc = "Soft reset by n commits" })
map("n", "<leader>gb", ":G blame<CR>", { desc = "Git blame" })
map("n", "<leader>gp", ":G push<CR>", { desc = "Git push" })
map("n", "<leader>gP", ":G push -f<CR>", { desc = "Git push (force)" })
map("n", "<leader>gi", ":G rebase -i", { desc = "Interactive rebase" })

----- visual mode -----
map("v", "<Leader>y", '"+y')
map("v", "<Leader>d", '"_d')
map("v", "<C-j>", ":m '>+1<CR>gv=gv", {
  desc = "Move visual selection down",
})
map("v", "<C-k>", ":m '<-2<CR>gv=gv", { desc = "Move visual selection up" })
map(
  "v",
  "<leader>sx",
  "y'<P'<O<ESC>'>o<ESC>:<C-u>'<,'>!/bin/bash<CR>",
  { desc = "execute command in shell and print output to buffer" }
)

----- visual mode -----
map("i", "jk", "<Esc>", { desc = "quick esc", silent = true })
