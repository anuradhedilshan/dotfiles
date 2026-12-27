-- Fuzzy Finder (Telescope)
local telescope = require('telescope')
local previewers = require('telescope.previewers')

-- Image preview support via chafa
local image_exts = {
  png = true,
  jpg = true,
  jpeg = true,
  webp = true,
  svg = true,
  gif = true,
  bmp = true,
  ico = true,
  avif = true,
  tiff = true,
}
local image_cache = {}
local image_cache_count = 0

local function render_image(filepath, width, height, callback)
  local stat = vim.uv.fs_stat(filepath)
  local mtime = stat and stat.mtime.sec or 0
  local key = string.format('%s|%d|%dx%d', filepath, mtime, width, height)
  if image_cache[key] then
    callback(image_cache[key])
    return
  end

  local output_lines = {}
  vim.fn.jobstart({
    'chafa',
    '--format=symbols',
    '--animate=off',
    '--size',
    string.format('%dx%d', width, height),
    '--',
    filepath,
  }, {
    stdout_buffered = true,
    on_stdout = function(_, data, _)
      if not data then return end
      if data[#data] == '' then
        table.remove(data)
      end
      output_lines = data
    end,
    on_exit = function(_, code, _)
      if code ~= 0 or #output_lines == 0 then
        return
      end
      if image_cache_count >= 50 then
        image_cache = {}
        image_cache_count = 0
      end
      local output = table.concat(output_lines, '\r\n')
      image_cache[key] = output
      image_cache_count = image_cache_count + 1
      callback(output)
    end,
  })
end

local function image_preview(filepath, bufnr, opts)
  local ext = vim.fn.fnamemodify(filepath, ':e'):lower()

  if image_exts[ext] and vim.fn.filereadable(filepath) == 1 and vim.fn.executable('chafa') == 1 then
    if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].buftype == 'terminal' then
      return
    end

    local term = vim.api.nvim_open_term(bufnr, {})
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(bufnr) then
        return
      end

      local winid = (opts and opts.winid and vim.api.nvim_win_is_valid(opts.winid))
          and opts.winid
        or vim.fn.bufwinid(bufnr)
      if winid == -1 or not vim.api.nvim_win_is_valid(winid) then
        winid = 0
      end

      local wininfo = vim.fn.getwininfo(winid)[1]
      local textoff = wininfo and wininfo.textoff or 0
      local width = math.max(10, vim.api.nvim_win_get_width(winid) - textoff - 2)
      local height = math.max(5, vim.api.nvim_win_get_height(winid) - 2)

      render_image(filepath, width, height, function(output)
        if vim.api.nvim_buf_is_valid(bufnr) then
          pcall(vim.api.nvim_chan_send, term, output)
        end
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