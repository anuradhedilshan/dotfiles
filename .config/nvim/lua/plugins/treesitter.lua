-- Treesitter configuration (nvim-treesitter main rewrite + Neovim 0.12+/0.13 API)
local ts = require('nvim-treesitter')
ts.setup {}

local ensure_installed = {
  'bash',
  'c',
  'diff',
  'html',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'vim',
  'vimdoc',
  'typescript',
  'javascript',
  'go',
  'rust',
}

vim.schedule(function()
  local installed = {}
  for _, lang in ipairs(ts.get_installed()) do
    installed[lang] = true
  end
  local missing = vim.tbl_filter(function(lang)
    return not installed[lang]
  end, ensure_installed)
  if #missing > 0 then
    if vim.fn.executable('tree-sitter') == 1 then
      ts.install(missing)
    else
      vim.notify_once(
        'nvim-treesitter: install `tree-sitter-cli` (e.g. `sudo pacman -S tree-sitter-cli`) to install missing parsers',
        vim.log.levels.WARN
      )
    end
  end
end)

-- Enable Treesitter highlighting, folding, and indentation when a parser is available
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-features', { clear = true }),
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.wo[0][0].foldmethod = 'expr'
      if args.match == 'ruby' then
        vim.bo[args.buf].syntax = 'on'
      else
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end
  end,
})

-- Treesitter textobjects (main branch API)
local ok_to, ts_textobjects = pcall(require, 'nvim-treesitter-textobjects')
if ok_to then
  ts_textobjects.setup {
    select = {
      lookahead = true,
    },
    move = {
      set_jumps = true,
    },
  }

  local ts_select = require('nvim-treesitter-textobjects.select')
  local select_maps = {
    ['af'] = '@function.outer',
    ['if'] = '@function.inner',
    ['ac'] = '@class.outer',
    ['ic'] = '@class.inner',
    ['aa'] = '@parameter.outer',
    ['ia'] = '@parameter.inner',
  }
  for lhs, query in pairs(select_maps) do
    vim.keymap.set({ 'x', 'o' }, lhs, function()
      ts_select.select_textobject(query, 'textobjects')
    end, { desc = 'Select ' .. query })
  end

  local ts_move = require('nvim-treesitter-textobjects.move')
  local move_maps = {
    { ']f', 'goto_next_start', '@function.outer', 'Next function start' },
    { ']c', 'goto_next_start', '@class.outer', 'Next class start' },
    { ']F', 'goto_next_end', '@function.outer', 'Next function end' },
    { ']C', 'goto_next_end', '@class.outer', 'Next class end' },
    { '[f', 'goto_previous_start', '@function.outer', 'Prev function start' },
    { '[c', 'goto_previous_start', '@class.outer', 'Prev class start' },
    { '[F', 'goto_previous_end', '@function.outer', 'Prev function end' },
    { '[C', 'goto_previous_end', '@class.outer', 'Prev class end' },
  }
  for _, m in ipairs(move_maps) do
    vim.keymap.set({ 'n', 'x', 'o' }, m[1], function()
      ts_move[m[2]](m[3], 'textobjects')
    end, { desc = m[4] })
  end
end

-- Treesitter context (sticky scope header)
pcall(function()
  require('treesitter-context').setup {
    max_lines = 3,
  }
end)
