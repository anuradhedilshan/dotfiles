-- Linting configuration
local lint = require('lint')

-- Register the markdownlint-cli2 linter
lint.linters.markdownlint_cli2 = {
  cmd = 'markdownlint-cli2',
  stdin = false,
  args = { '--stdin' },
  stream = 'stdout',
  ignore_exitcode = true,
}

-- Associate the linter with markdown filetypes
lint.linters_by_ft = {
  markdown = { 'markdownlint_cli2' },
}

-- Guard against missing binaries
if vim.fn.executable('markdownlint-cli2') == 1 then
  local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
  vim.api.nvim_create_autocmd({ 'BufWritePost', 'InsertLeave' }, {
    group = lint_augroup,
    callback = function()
      if vim.bo.modifiable then
        lint.try_lint()
      end
    end,
  })
end
