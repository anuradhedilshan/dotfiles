-- Trouble diagnostics list (lazy-loaded on first keymap or :Trouble command)
local trouble_loaded = false

local function ensure_trouble()
  if trouble_loaded then
    return
  end
  trouble_loaded = true
  pcall(function()
    require('trouble').setup {}
  end)
end

vim.api.nvim_create_autocmd('CmdUndefined', {
  pattern = 'Trouble',
  once = true,
  callback = ensure_trouble,
})

local function trouble_cmd(args)
  return function()
    ensure_trouble()
    vim.cmd('Trouble ' .. args)
  end
end

vim.keymap.set('n', '<leader>qq', trouble_cmd('diagnostics toggle'), { desc = 'Diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>qx', trouble_cmd('diagnostics toggle filter.buf=0'), { desc = 'Buffer Diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>qs', trouble_cmd('symbols toggle focus=false'), { desc = 'Symbols (Trouble)' })
vim.keymap.set('n', '<leader>ql', trouble_cmd('lsp toggle focus=false win.position=right'), { desc = 'LSP Definitions / references / ... (Trouble)' })
vim.keymap.set('n', '<leader>qL', trouble_cmd('loclist toggle'), { desc = 'Location List (Trouble)' })
vim.keymap.set('n', '<leader>qQ', trouble_cmd('qflist toggle'), { desc = 'Quickfix List (Trouble)' })