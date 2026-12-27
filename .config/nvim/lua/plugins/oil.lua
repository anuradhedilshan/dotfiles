-- Oil.nvim file manager
require('oil').setup {
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
  -- Disable Oil's <C-h>/<C-l> so nvim-tmux-navigation works seamlessly inside Oil
  keymaps = {
    ['<C-h>'] = false,
    ['<C-l>'] = false,
  },
  update_cwd = false,
  restore_win_options = true,
}

-- Image preview support via chafa in Oil's preview window (<C-p>)
local oil_util = require('oil.util')
oil_util._orig_read_file_to_scratch_buffer = oil_util._orig_read_file_to_scratch_buffer
  or oil_util.read_file_to_scratch_buffer
local orig_read_file_to_scratch_buffer = oil_util._orig_read_file_to_scratch_buffer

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

oil_util.read_file_to_scratch_buffer = function(path, preview_method)
  local ext = vim.fn.fnamemodify(path, ':e'):lower()
  if not image_exts[ext] or vim.fn.filereadable(path) ~= 1 or vim.fn.executable('chafa') ~= 1 then
    return orig_read_file_to_scratch_buffer(path, preview_method)
  end

  local bufnr = vim.api.nvim_create_buf(false, true)
  if bufnr == 0 then
    return nil
  end

  vim.bo[bufnr].bufhidden = 'wipe'
  local term = vim.api.nvim_open_term(bufnr, {})

  vim.schedule(function()
    if not vim.api.nvim_buf_is_valid(bufnr) then
      return
    end

    local winid = vim.fn.bufwinid(bufnr)
    if winid == -1 or not vim.api.nvim_win_is_valid(winid) then
      return
    end

    local wininfo = vim.fn.getwininfo(winid)[1]
    local textoff = wininfo and wininfo.textoff or 0
    local width = math.max(10, vim.api.nvim_win_get_width(winid) - textoff - 2)
    local height = math.max(5, vim.api.nvim_win_get_height(winid) - 2)

    render_image(path, width, height, function(output)
      if vim.api.nvim_buf_is_valid(bufnr) then
        pcall(vim.api.nvim_chan_send, term, output)
      end
    end)
  end)

  return bufnr
end

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
vim.keymap.set('n', '<leader>e', '<CMD>Oil<CR>', { desc = 'File Explorer (Oil)' })
