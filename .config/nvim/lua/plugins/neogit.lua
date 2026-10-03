-- Neogit Git client interface
pcall(function()
  require('neogit').setup {}
end)

vim.keymap.set('n', '<leader>gs', '<cmd>Neogit<CR>', { desc = 'Open neogit Status' })