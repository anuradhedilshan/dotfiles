-- Oil.nvim file manager
require('oil').setup {
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
  update_cwd = false,
  restore_win_options = true,
}

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
vim.keymap.set('n', '<leader>e', '<CMD>Oil<CR>', { desc = 'File Explorer (Oil)' })
