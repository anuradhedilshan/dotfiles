-- Obsidian vault integration
pcall(function()
  require('obsidian').setup {
    legacy_commands = false,
    workspaces = {
      {
        name = 'Notes',
        path = '~/Documents/Knowledge_Base',
      },
    },
    templates = {
      folder = '📒 Templates',
    },
    daily_notes = {
      template = 'daily-note.md',
      default_tags = { 'daily' },
      folder = '🚀 Notes/Daily Notes',
    },
  }
end)

vim.keymap.set('n', '<leader>nd', '<cmd>Obsidian dailies<CR>', { desc = 'Obsidian daily note' })
vim.keymap.set('n', '<leader>nt', '<cmd>Obsidian today<CR>', { desc = 'Obsidian today note' })
vim.keymap.set('n', '<leader>nd', '<cmd>Obsidian new_from_template <CR>', { desc = 'Create from template' })
vim.keymap.set('n', '<leader>ns', '<cmd>Obsidian search<CR>', { desc = 'Search Obsidian' })
vim.keymap.set('n', '<leader>nn', '<cmd>Obsidian new<CR>', { desc = 'Create new note' })
vim.keymap.set('n', '<leader>no', '<cmd>Obsidian open<CR>', { desc = 'Open Obsidian' })
