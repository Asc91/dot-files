vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.number = true
vim.o.relativenumber = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.signcolumn = "yes"
vim.o.wrap = false
vim.o.winborder = "rounded"
vim.o.conceallevel = 2

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/catppuccin/nvim" },
	{ src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/Saghen/blink.cmp" },
	{ src = "https://github.com/jbyuki/nabla.nvim" },
	{ src = "https://github.com/folke/snacks.nvim" },
})

require "snacks".setup({
	explorer = { enabled = true },
	picker = { enabled = true },
	statuscolumn = { enabled = true },
})

require "blink.cmp".setup({
	keymap = { preset = 'default' },
	appearance = {
		nerd_font_variant = 'mono'
	},
	completion = { documentation = { auto_show = false } },
	sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	},
	fuzzy = { implementation = "lua" }
})

require "render-markdown".setup({
	completions = { blink = { enabled = true } },
	latex = { enabled = false }
})

require "nvim-treesitter".setup({
	ensure_installed = { "c", "cpp", "python", "rust", "latex", "tsx" },
	highlight = { enable = true }
})

require "mason".setup({})
vim.lsp.enable({ "lua_ls", "clangd", "pyright", "rust-analyzer", "typescript-language-server" })
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			}
		}
	}
})

local keymap = vim.keymap.set
-- Navigating
keymap('n', '<leader>e', ':lua Snacks.explorer()<CR>', { desc = "Toggle explorer" })

-- Find stuff
keymap('n', '<leader>ff', ':lua Snacks.picker.smart()<CR>', { desc = "Find files" })
keymap('n', '<leader>fb', ':lua Snacks.picker.buffers()<CR>', { desc = "Find buffers" })
keymap('n', '<leader>fg', ':lua Snacks.picker.grep()<CR>', { desc = "Grep Live" })
keymap('n', '<leader>fh', ':lua Snacks.picker.help()<CR>', { desc = "Grep Help tags" })
keymap('n', '<leader>fk', ':lua Snacks.picker.keymaps()<CR>', { desc = "Find keymaps" })
keymap('n', "<leader>fs", ':lua Snacks.picker.lsp_symbols()<CR>', { desc = "LSP Symbols" })
keymap('n', "<leader>fS", ':lua Snacks.picker.lsp_workspace_symbols()<CR>', { desc = "LSP Workspace Symbols" })

-- Debug
keymap('n', "<leader>dd", ':lua Snacks.picker.diagnostics_buffer()<CR>', { desc = "Buffer diagnostic" })
keymap('n', "<leader>dD", ':lua Snacks.picker.diagnostics()<CR>', { desc = "Diagnostic" })

-- LSP
keymap('n', "<leader>gd", ':lua Snacks.picker.lsp_definitions()<CR>', { desc = "Goto Definition" })
keymap('n', "<leader>gD", ':lua Snacks.picker.lsp_declarations()<CR>', { desc = "Goto Declaration" })
keymap('n', "<leader>gr", ':lua Snacks.picker.lsp_references()<CR>', { nowait = true, desc = "References" })
keymap('n', "<leader>gI", ':lua Snacks.picker.lsp_implementations()<CR>', { desc = "Goto Implementation" })
keymap('n', "<leader>gy", ':lua Snacks.picker.lsp_type_definitions()<CR>', { desc = "Goto T[y]pe Definition" })

-- Other
keymap('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "Code action" })
keymap('n', '<leader>cd', vim.diagnostic.open_float, { desc = "Diagnostic under cursor" })
keymap('n', '<leader>cf', vim.lsp.buf.format, { desc = "Format code" })

keymap('n', '<leader>p', ':lua require("nabla").popup()<CR>', { desc = "Popup Inline math" })

keymap('n', '<leader>w', ':write<CR>', { desc = "Write to file" })
keymap({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
keymap({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')

-- Util
keymap('n', '<A-j>', ':m .+1<CR>==', {desc = "Move text up in normal mode"})
keymap('n', '<A-k>', ':m .-2<CR>==', {desc = "Move text down in normal mode"})
keymap('v', '<A-j>', ":m '>+1<CR>gv=gv", {desc = "Move text up in visual mode"})
keymap('v', '<A-k>', ":m '<-2<CR>gv=gv", {desc = "Move text down in visual mode"})

vim.cmd("colorscheme catppuccin")

