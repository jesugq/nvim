do
  local venture = require('libfuns.venture')

  -- <leader>v
  vim.keymap.set('n', '<leader>vw', function() venture.view_directory() end, { desc = '[v]iew [w]orking directory' })
  vim.keymap.set('n', '<leader>vf', function() venture.view_filename() end, { desc = '[v]iew [f]ilename' })
  vim.keymap.set('n', '<leader>vl', function() venture.view_line() end, { desc = '[v]iew [l]ine' })
  vim.keymap.set('n', '<leader>vdd', function() venture.view_dd() end, { desc = '[v]iew [d]elete [d]elete' })
  vim.keymap.set('n', '<leader>vyy', function() venture.view_yy() end, { desc = '[v]iew [y]ank [y]ank' })
end
