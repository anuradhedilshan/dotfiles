-- Linting configuration
local lint = require('lint')

-- Use nvim-lint's built-in markdownlint-cli2 linter (includes stdin + parser)
lint.linters_by_ft = {
  markdown = { 'markdownlint-cli2' },
}

local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
vim.api.nvim_create_autocmd({ 'BufWritePost', 'InsertLeave' }, {
  group = lint_augroup,
  callback = function()
    if not vim.bo.modifiable then
      return
    end
    local names = lint.linters_by_ft[vim.bo.filetype]
    if not names or #names == 0 then
      return
    end
    local available = vim.tbl_filter(function(name)
      local linter = lint.linters[name]
      local cmd = type(linter) == 'function' and linter().cmd or (linter and linter.cmd)
      return type(cmd) == 'string' and vim.fn.executable(cmd) == 1
    end, names)
    if #available > 0 then
      lint.try_lint(available)
    end
  end,
})
