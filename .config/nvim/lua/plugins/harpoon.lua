-- Harpoon file navigation (Harpoon v2)
local harpoon = require('harpoon')

harpoon:setup {
  settings = {
    save_on_toggle = true,
  },
}

vim.keymap.set('n', '<leader>a', function()
  harpoon:list():add()
end, { desc = 'Harpoon File' })

vim.keymap.set('n', '<leader>h', function()
  harpoon.ui:toggle_quick_menu(harpoon:list(), {
    ui_width_ratio = 0.8,
  })
end, { desc = 'Harpoon Quick Menu' })

for i = 1, 9 do
  vim.keymap.set('n', '<leader>' .. i, function()
    harpoon:list():select(i)
  end, { desc = 'Harpoon to File ' .. i })
end
