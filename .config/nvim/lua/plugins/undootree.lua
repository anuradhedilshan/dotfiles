-- Undotree history visualizer (self-contained lazy loading; setup() is optional for defaults)
vim.keymap.set('n', '<leader>u', function()
  require('undotree').toggle()
end, { desc = 'Toggle Undotree' })