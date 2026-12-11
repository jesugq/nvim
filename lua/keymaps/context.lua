do
  local context = require('libfuns.context')

  -- <leader>c
  vim.keymap.set('n', '<leader>cw', function() context.copy_directory('r') end, { desc = '[c]opy [w]orking directory relative' })
  vim.keymap.set('n', '<leader>cW', function() context.copy_directory('a') end, { desc = '[c]opy [w]orking directory absolute' })
  vim.keymap.set('n', '<leader>cf', function() context.copy_filename('r') end, { desc = '[c]opy [f]ilename relative' })
  vim.keymap.set('n', '<leader>cF', function() context.copy_filename('a') end, { desc = '[c]opy [f]ilename absolute' })
  vim.keymap.set('n', '<leader>ct', function() context.copy_filename('p') end, { desc = '[c]opy [t]his present' })
  vim.keymap.set('n', '<leader>cT', function() context.copy_filename('e') end, { desc = '[C]opy [T]his explicit' })
  vim.keymap.set('n', '<leader>cl', function() context.copy_line('r') end, { desc = '[c]opy [l]ine relative' })
  vim.keymap.set('x', '<leader>cl', function() context.copy_visual_line('r') end, { desc = '[c]opy [l]ines relative' })
  vim.keymap.set('n', '<leader>cL', function() context.copy_line('a') end, { desc = '[c]opy [L]ine absolute' })
  vim.keymap.set('x', '<leader>cL', function() context.copy_visual_line('a') end, { desc = '[c]opy [L]ines absolute' })
  vim.keymap.set('n', '<leader>cdd', 'ggVGD', { desc = '[c]opy [d]elete [d]elete' })
  vim.keymap.set('n', '<leader>cyy', 'ggVGY', { desc = '[c]opy [y]ank [y]ank' })
end
