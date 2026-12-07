do
  vim.pack.add { 'https://github.com/3rd/image.nvim' }
  local image = require('image')
  local tmux = require('image/utils/tmux')

  -- Let Tmux own sixel in the pane. DCS tmux passthrough paints the outer
  -- terminal and Tmux then covers the pane, so the picture only showed in
  -- status-format[1].
  tmux.escape = function(sequence)
    return sequence
  end

  local hijack_patterns = { '*.png', '*.jpg', '*.jpeg', '*.gif', '*.webp', '*.avif' }

  vim.api.nvim_create_autocmd({ 'BufWinEnter', 'BufReadPre' }, {
    pattern = hijack_patterns,
    callback = function()
      vim.opt_local.winbar = ''
      vim.opt_local.number = false
      vim.opt_local.relativenumber = false
      vim.opt_local.signcolumn = 'no'
      vim.opt_local.cursorline = false
      vim.opt_local.cursorcolumn = false
    end,
  })

  image.setup {
    backend = 'sixel',
    processor = 'magick_cli',
    integrations = {
      markdown = { enabled = false, },
      asciidoc = { enabled = false, },
      neorg = { enabled = false, },
      rst = { enabled = false, },
      typst = { enabled = false, },
      html = { enabled = false, },
      css = { enabled = false, },
      syslang = { enabled = false, },
      org = { enabled = false, },
    },
    max_width = nil,
    max_height = nil,
    max_width_window_percentage = 100,
    max_height_window_percentage = 100,
    editor_only_render_when_focused = false,
    tmux_show_only_in_active_window = false,
    hijack_file_patterns = hijack_patterns,
  }

  vim.api.nvim_create_autocmd('FileType', {
    pattern = 'image_nvim',
    callback = function(event)
      vim.defer_fn(function()
        if not vim.api.nvim_buf_is_valid(event.buf) then
          return
        end
        for _, img in ipairs(image.get_images({ buffer = event.buf })) do
          img:render()
        end
      end, 1000)
    end,
  })
end
