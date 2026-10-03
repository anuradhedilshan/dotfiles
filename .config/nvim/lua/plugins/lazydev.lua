-- lazydev: LuaLS configuration for Neovim runtime and plugins
require('lazydev').setup {
  library = {
    { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
  },
}