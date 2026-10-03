-- Plugin management using Neovim's built-in vim.pack (see https://neovim.io/doc/user/pack/)

-- Ensure data/site directory is in packpath
local site_dir = vim.fn.stdpath('data') .. '/site'
local packpaths = vim.opt.packpath:get()
local found = false
for _, p in ipairs(packpaths) do
  if p == site_dir then
    found = true
    break
  end
end
if not found then
  vim.opt.packpath:prepend(site_dir)
end

-- Helper for GitHub URLs
local function gh(repo)
  return 'https://github.com/' .. repo
end

-- Hooks for post-install and post-update (see :help PackChanged)
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
      vim.notify('Building telescope-fzf-native...', vim.log.levels.INFO)
      vim.system({ 'make' }, { cwd = ev.data.path }):wait()
    end
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      pcall(vim.cmd, 'TSUpdate')
    end
  end,
})

-- Plugin specifications
local specs = {
  -- Package & Tool Management
  gh('mason-org/mason.nvim'),
  gh('mason-org/mason-lspconfig.nvim'),
  gh('WhoIsSethDaniel/mason-tool-installer.nvim'),

  -- LSP & Language Intelligence
  gh('neovim/nvim-lspconfig'),
  gh('j-hui/fidget.nvim'),
  gh('folke/lazydev.nvim'),

  -- Completion & Snippets
  { src = gh('saghen/blink.cmp'), version = '*' },
  gh('rafamadriz/friendly-snippets'),

  -- Treesitter & Syntax
  gh('nvim-treesitter/nvim-treesitter'),
  gh('nvim-treesitter/nvim-treesitter-textobjects'),
  gh('nvim-treesitter/nvim-treesitter-context'),

  -- Formatting & Linting
  gh('stevearc/conform.nvim'),
  gh('mfussenegger/nvim-lint'),

  -- Debugging (DAP)
  gh('mfussenegger/nvim-dap'),
  gh('rcarriga/nvim-dap-ui'),
  gh('nvim-neotest/nvim-nio'),
  gh('jay-babu/mason-nvim-dap.nvim'),
  gh('leoluz/nvim-dap-go'),

  -- Core Libraries & Dependencies
  gh('nvim-lua/plenary.nvim'),
  gh('nvim-tree/nvim-web-devicons'),

  -- Search, Fuzzy Finder & Navigation
  gh('nvim-telescope/telescope.nvim'),
  gh('nvim-telescope/telescope-fzf-native.nvim'),
  gh('nvim-telescope/telescope-ui-select.nvim'),
  { src = gh('ThePrimeagen/harpoon'), version = 'harpoon2' },
  gh('folke/which-key.nvim'),
  gh('folke/trouble.nvim'),

  -- Git Integration
  gh('lewis6991/gitsigns.nvim'),
  gh('NeogitOrg/neogit'),
  gh('sindrets/diffview.nvim'),

  -- File Explorer & Undo
  gh('stevearc/oil.nvim'),
  { src = gh('jiaoshijie/undotree'), name = 'undotree' },

  -- UI, Status & Themes
  { src = gh('akinsho/bufferline.nvim'), version = '*' },
  gh('RRethy/base16-nvim'),
  { src = gh('rose-pine/neovim'), name = 'rose-pine' },

  -- AI
  gh('supermaven-inc/supermaven-nvim'),

  -- Notes & LaTeX
  gh('obsidian-nvim/obsidian.nvim'),
  gh('lervag/vimtex'),

  -- Terminal / Tmux
  gh('alexghergh/nvim-tmux-navigation'),
}

-- Add all plugins to session
vim.pack.add(specs, { confirm = false })

-- User commands to manage plugins via vim.pack
vim.api.nvim_create_user_command('PackUpdate', function(opts)
  local names = #opts.fargs > 0 and opts.fargs or nil
  vim.pack.update(names)
end, { nargs = '*', desc = 'Update vim.pack plugins' })

vim.api.nvim_create_user_command('PackStatus', function()
  vim.pack.update(nil, { offline = true })
end, { desc = 'View vim.pack plugins status' })

vim.api.nvim_create_user_command('PackDelete', function(opts)
  if #opts.fargs > 0 then
    vim.pack.del(opts.fargs)
  else
    vim.notify('Usage: :PackDelete <plugin-name>', vim.log.levels.WARN)
  end
end, { nargs = '+', desc = 'Delete vim.pack plugins from disk' })

-- Load and configure each plugin module
local modules = {
  'plugins.which-key',
  'plugins.dankcolors',
  'plugins.color',
  'plugins.lazydev',
  'plugins.blink-cmp',
  'plugins.lspconfig',
  'plugins.conform',
  'plugins.lint',
  'plugins.treesitter',
  'plugins.telescope',
  'plugins.oil',
  'plugins.bufferline',
  'plugins.harpoon',
  'plugins.debug',
  'plugins.gitsigns',
  'plugins.neogit',
  'plugins.obsidian',
  'plugins.supermaven',
  'plugins.tmux',
  'plugins.trobule',
  'plugins.undootree',
  'plugins.latex',
}

for _, mod in ipairs(modules) do
  local ok, err = pcall(require, mod)
  if not ok then
    vim.notify('Error loading ' .. mod .. ':\n' .. tostring(err), vim.log.levels.ERROR)
  end
end
