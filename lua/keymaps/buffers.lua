do
  local buffers = require('libfuns.buffers')

  -- <leader>b
  vim.keymap.set('n', '<leader>bb', '<C-^>', { desc = '[b]uffer [b]uffer' })
  vim.keymap.set('n', '<leader>bs', function() vim.cmd('w') end, { desc = '[b]uffer [s]ave' })
  vim.keymap.set('n', '<leader>bN', function() buffers.buffer_number() end, { desc = '[b]uffer [N]umber' })
  vim.keymap.set('n', '<leader>bR', function() buffers.buffer_random(vim.fn.expand('%:.:h')) end, { desc = '[b]uffer [v]iew' })
  vim.keymap.set('n', '<leader>bS', function() buffers.buffer_save_as() end, { desc = '[b]uffer [S]ave as' })
  vim.keymap.set('n', '<leader>bI', function() vim.cmd('checktime') end, { desc = '[b]uffer [I]nfo' })
  vim.keymap.set('n', '<leader>bU', function() vim.cmd('recover') end, { desc = '[b]uffer [U]ndo' })
  vim.keymap.set('n', '<leader>bW', function() buffers.buffer_wrap() end, { desc = '[b]uffer [W]rap' })
  vim.keymap.set('n', '<leader>bY', function() buffers.buffer_filetype() end, { desc = '[b]uffer [Y]ak' })
end
