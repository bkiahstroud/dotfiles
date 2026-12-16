local now, now_if_args, later = Config.now, Config.now_if_args, Config.later

now(function()
  vim.cmd('colorscheme minischeme')
end)

vim.g.have_nerd_font = true
vim.o.scrolloff = 5
vim.o.confirm = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.listchars = 'extends:…,nbsp:␣,precedes:…,tab:» '
vim.o.inccommand = 'split'
vim.o.autoindent = true
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.spelloptions = 'camel'
vim.o.winborder = 'single'
vim.o.pumborder = 'single'

-- vim.diagnostic.config({
--   virtual_lines = {
--     current_line = true,
--   },
-- })

-- Override options by listing them before mini.basics setup
now(function()
  require('mini.basics').setup({
    options = { extra_ui = true },
    mappings = {
      -- Create `<C-hjkl>` mappings for window navigation
      windows = true,

      -- Make */# not move cursor and better integrated n/N
      search = true,
    },
    autocommands = {
      -- Set 'relativenumber' only in linewise and blockwise Visual mode
      relnum_in_visual_mode = true,
    },
  })
end)

-- vim.o.iskeyword = '@,48-57,_,192-255,-'
--
-- -- Pattern for a start of numbered list (used in `gw`). This reads as
-- -- "Start of list item is: at least one special character (digit, -, +, *)
-- -- possibly followed by punctuation (. or `)`) followed by at least one space".
-- vim.o.formatlistpat = [[^\s*[0-9\-\+\*]\+[\.\)]*\s\+]]
--
-- vim.o.complete    = '.,w,b,kspell' -- TODO: research
-- vim.o.completeopt = 'menuone,noselect,fuzzy,nosort' -- TODO: research
--
-- vim.schedule(function()
--   vim.o.clipboard = 'unnamedplus'
-- end)

local diagnostic_opts = {
  -- Show signs on top of any other sign, but only for warnings and errors
  signs = { priority = 9999, severity = { min = 'WARN', max = 'ERROR' } },

  -- Show all diagnostics as underline (for their messages type `<Leader>ld`)
  underline = { severity = { min = 'HINT', max = 'ERROR' } },

  virtual_lines = {
    current_line = true,
  },
  -- virtual_text = {
  --   current_line = true,
  --   severity = { min = 'ERROR', max = 'ERROR' },
  -- },

  -- Don't update diagnostics when typing
  update_in_insert = false,
}

-- Use `later()` to avoid sourcing `vim.diagnostic` on startup
Config.later(function()
  vim.diagnostic.config(diagnostic_opts)
end)
