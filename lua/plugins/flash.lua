local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/flash.nvim' }

local flash = require 'flash'
flash.setup {}

vim.keymap.set({ 'n', 'x', 'o' }, 's', function() flash.jump() end, { desc = 'Flash' })
vim.keymap.set({ 'n', 'x', 'o' }, 'S', function() flash.treesitter() end, { desc = 'Flash Treesitter' })
vim.keymap.set('o', 'r', function() flash.remote() end, { desc = 'Remote Flash' })
vim.keymap.set({ 'o', 'x' }, 'R', function() flash.treesitter_search() end, { desc = 'Treesitter Search' })
vim.keymap.set('c', '<c-s>', function() flash.toggle() end, { desc = 'Toggle Flash Search' })

vim.keymap.set({ 'n', 'x', 'o' }, 'D', function()
  flash.jump {
    action = function(match, state)
      vim.api.nvim_win_call(match.win, function()
        vim.api.nvim_win_set_cursor(match.win, match.pos)
        vim.diagnostic.open_float()
      end)
      state:restore()
    end,
  }
end, { desc = 'Flash remote to Diagnostic' })

vim.keymap.set({ 'n', 'x', 'o' }, 'I', function()
  flash.jump {
    action = function(match, state)
      vim.api.nvim_win_call(match.win, function()
        vim.api.nvim_win_set_cursor(match.win, match.pos)
        vim.lsp.buf.hover()
      end)
      state:restore()
    end,
  }
end, { desc = 'Flash remote to LSP Hover' })
