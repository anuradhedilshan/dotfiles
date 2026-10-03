-- Fuzzy Finder (Telescope)
local telescope = require('telescope')

telescope.setup {
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown(),
    },
  },
}

-- Enable Telescope extensions if available
pcall(telescope.load_extension, 'fzf')
pcall(telescope.load_extension, 'ui-select')

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

-- Image preview support via chafa
local previewers = require('telescope.previewers')
local image_cache = {}

local function render_image(filepath, max_width, callback)
  local key = filepath .. '|w' .. max_width
  if image_cache[key] then
    callback(image_cache[key])
    return
  end

  vim.fn.jobstart({
    'chafa',
    '--size',
    tostring(max_width) .. 'x',
    filepath,
  }, {
    stdout_buffered = true,
    on_stdout = function(_, data, _)
      if not data then return end
      local output = table.concat(data, '\r\n')
      image_cache[key] = output
      callback(output)
    end,
  })
end

local function image_preview(filepath, bufnr, opts)
  local ext = vim.fn.fnamemodify(filepath, ':e'):lower()
  local is_image = vim.tbl_contains({ 'png', 'jpg', 'jpeg', 'webp', 'svg' }, ext)

  if is_image then
    local term = vim.api.nvim_open_term(bufnr, {})
    vim.schedule(function()
      local winid = vim.fn.bufwinid(bufnr)
      if winid == -1 then
        winid = 0
      end

      local width = vim.api.nvim_win_get_width(winid) - 2
      if width < 10 then width = 40 end

      render_image(filepath, width, function(output)
        vim.api.nvim_chan_send(term, output)
      end)
    end)
  else
    previewers.buffer_previewer_maker(filepath, bufnr, opts)
  end
end

telescope.setup {
  defaults = {
    buffer_previewer_maker = image_preview,
  },
}

vim.keymap.set('n', '<leader>/', function()
  builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, { desc = '[/] Fuzzily search in current buffer' })

vim.keymap.set('n', '<leader>s/', function()
  builtin.live_grep {
    grep_open_files = true,
    prompt_title = 'Live Grep in Open Files',
  }
end, { desc = '[S]earch [/] in Open Files' })

vim.keymap.set('n', '<leader>sn', function()
  builtin.find_files { cwd = vim.fn.stdpath 'config' }
end, { desc = '[S]earch [N]eovim files' })