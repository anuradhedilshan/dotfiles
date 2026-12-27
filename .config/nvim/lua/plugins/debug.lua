-- debug.lua
-- Debug Adapter Protocol (DAP) configuration (lazy-loaded on first debug keymap)

local dap_loaded = false

local function ensure_dap()
  if dap_loaded then
    return require('dap'), require('dapui')
  end
  dap_loaded = true

  local dap = require('dap')
  local dapui = require('dapui')

  -- Setup mason-nvim-dap (mason.nvim is already configured in plugins/lspconfig.lua)
  require('mason-nvim-dap').setup {
    automatic_installation = true,
    handlers = {},
    ensure_installed = {
      'delve',
    },
  }

  -- Dap UI setup
  dapui.setup {
    icons = { expanded = '▾', collapsed = '▸', current_frame = '*' },
    controls = {
      icons = {
        pause = '⏸',
        play = '▶',
        step_into = '⏎',
        step_over = '⏭',
        step_out = '⏮',
        step_back = 'b',
        run_last = '▶▶',
        terminate = '⏹',
        disconnect = '⏏',
      },
    },
  }

  dap.listeners.after.event_initialized['dapui_config'] = dapui.open
  dap.listeners.before.event_terminated['dapui_config'] = dapui.close
  dap.listeners.before.event_exited['dapui_config'] = dapui.close

  -- Install golang specific config
  require('dap-go').setup {
    delve = {
      detached = vim.fn.has('win32') == 0,
    },
  }

  return dap, dapui
end

-- Keymaps (trigger lazy DAP setup on first use)
vim.keymap.set('n', '<F5>', function()
  local dap = ensure_dap()
  dap.continue()
end, { desc = 'Debug: Start/Continue' })
vim.keymap.set('n', '<F1>', function()
  local dap = ensure_dap()
  dap.step_into()
end, { desc = 'Debug: Step Into' })
vim.keymap.set('n', '<F2>', function()
  local dap = ensure_dap()
  dap.step_over()
end, { desc = 'Debug: Step Over' })
vim.keymap.set('n', '<F3>', function()
  local dap = ensure_dap()
  dap.step_out()
end, { desc = 'Debug: Step Out' })
vim.keymap.set('n', '<leader>b', function()
  local dap = ensure_dap()
  dap.toggle_breakpoint()
end, { desc = 'Debug: Toggle Breakpoint' })
vim.keymap.set('n', '<leader>B', function()
  local dap = ensure_dap()
  dap.set_breakpoint(vim.fn.input('Breakpoint condition: '))
end, { desc = 'Debug: Set Breakpoint' })
vim.keymap.set('n', '<F7>', function()
  local _, dapui = ensure_dap()
  dapui.toggle()
end, { desc = 'Debug: See last session result.' })
