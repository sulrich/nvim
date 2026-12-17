-- ftplugins/markdown.lua

-- this is to address markdown "markup" being hidden
vim.opt_local.conceallevel= 0

-- enable spell checking
vim.opt_local.spell = true

-- don't flag @mentions or #tags as misspelled
vim.cmd([=[syn match noSpell /[@#]\w\%(\w\|-\)*[[:punct:]]*/  contains=@NoSpell]=])

-- make sure that this is set explicitly
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.expandtab = true

-- fix list indentation: disable vim's markdown indentexpr which hardcodes 4 spaces
-- this allows shiftwidth=2 to work correctly for list items
vim.opt_local.indentexpr = ""
vim.opt_local.autoindent = true
vim.opt_local.smartindent = false

-- configure list formatting
-- this pattern matches: -, *, +, and numbered lists (1., 2., etc.)
vim.opt_local.formatlistpat = [[^\s*\%(\d\+\.\|[-*+]\)\s\+]]
vim.opt_local.formatoptions:append("n")

-- keep gq on the builtin formatter so textwidth/formatoptions are honored.
-- nvim's lsp defaults (lsp._set_defaults) set formatexpr to vim.lsp.formatexpr()
-- whenever formatexpr/formatprg are empty or were last set by a runtime script.
-- that runs on attach AND again on dynamic capability registration after attach
-- (rumdl does this), so clearing formatexpr to "" in on_attach/LspAttach doesn't
-- stick.  instead, set it to a non-empty value from user config: nvim leaves it
-- alone, and since "1" is non-zero vim falls back to its internal formatting.
-- see also the rumdl entry in lua/plugins/lsp.lua.
-- diagnose with: `:verbose set formatexpr?`  (expect: formatexpr=1, from this file)
vim.opt_local.formatexpr = "1"

-- preview the current file in the obsidian app
vim.keymap.set('n', '<leader>m', function()
  vim.system({ 'open', '-a', 'Obsidian', vim.api.nvim_buf_get_name(0) })
end, { buffer = true, silent = true, desc = "preview in obsidian" })
