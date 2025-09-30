-- plugin
return {
  'ojroques/nvim-osc52',
  config = function()
    require('osc52').setup()
    local function copy(lines, _)
      require('osc52').copy(table.concat(lines, '\n'))
    end
    vim.g.clipboard = {
      name = 'osc52',
      copy = { ['+'] = copy, ['*'] = copy },
      paste = {
        ['+'] = function()
          return { vim.fn.getreg '+' }, {}
        end,
        ['*'] = function()
          return { vim.fn.getreg '*' }, {}
        end,
      },
      cache_enabled = 0,
    }
    vim.opt.clipboard = 'unnamedplus'
  end,
}
