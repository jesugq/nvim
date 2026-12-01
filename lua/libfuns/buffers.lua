do
  local FUNCTION = {}

  FUNCTION.buffer_random = function(path)
    local full_path = vim.fn.expand(path)
    local buffered_files = {}
    local uv = vim.uv or vim.loop
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
        local name = vim.api.nvim_buf_get_name(buf)
        if name ~= '' then
          local normalized = uv.fs_realpath(name) or vim.fs.normalize(vim.fn.fnamemodify(name, ':p'))
          buffered_files[normalized] = true
        end
      end
    end

    local files = {}
    for name, type in vim.fs.dir(full_path) do
      if type == 'file' then
        local file = vim.fs.joinpath(full_path, name)
        local normalized = uv.fs_realpath(file) or vim.fs.normalize(vim.fn.fnamemodify(file, ':p'))
        if not buffered_files[normalized] then
          table.insert(files, file)
        end
      end
    end

    if #files == 0 then
      return
    end

    math.randomseed((vim.uv or vim.loop).hrtime())
    local file = files[math.random(#files)]

    local prev_buffer = vim.api.nvim_get_current_buf()
    vim.cmd('edit ' .. vim.fn.fnameescape(file))
    local next_buffer = vim.api.nvim_get_current_buf()

    local prev_valid = vim.api.nvim_buf_is_valid(prev_buffer)
    local prev_unique = prev_buffer ~= next_buffer

    if prev_valid and prev_unique then
      pcall(Snacks.bufdelete.delete, { buf = prev_buffer, })
    end
  end

  FUNCTION.buffer_wrap = function()
    local win = vim.api.nvim_get_current_win()
    local new_state = not vim.wo[win].wrap
    vim.api.nvim_set_option_value('wrap', new_state, { win = win })
    vim.api.nvim_set_option_value('linebreak', new_state, { win = win })
  end

  FUNCTION.buffer_number = function()
    local win = vim.api.nvim_get_current_win()
    vim.api.nvim_set_option_value('relativenumber', not vim.wo[win].relativenumber, { win = win })
  end

  FUNCTION.buffer_save_as = function()
    Snacks.input({ prompt = 'save as:', default = vim.fn.expand('%') }, function(value)
      value = vim.trim(value or '')
      if value == '' then
        return
      end

      vim.cmd.saveas({ args = { value } })
    end)
  end

  FUNCTION.buffer_filetype = function()
    local saved_completeopt = vim.o.completeopt
    vim.o.completeopt = 'menuone,noselect,noinsert'

    local win = Snacks.input({ prompt = 'filetype:', completion = 'filetype' }, function(value)
      vim.o.completeopt = saved_completeopt
      value = vim.trim(value or '')
      if value == '' then
        return
      end

      vim.bo.filetype = value
    end)

    local function show_matches()
      if not win:valid() or vim.api.nvim_get_current_buf() ~= win.buf or vim.fn.mode() ~= 'i' then
        return
      end

      local text = win:text()
      if text == '' then
        return
      end

      local info = vim.fn.complete_info({ 'selected', 'items' })
      if info.selected ~= -1 and info.items[info.selected + 1] and info.items[info.selected + 1].word == text then
        return
      end

      local items = vim.fn.getcompletion(text, 'filetype')
      if #items == 0 then
        return
      end

      vim.fn.complete(1, items)
    end

    vim.api.nvim_create_autocmd('TextChangedI', {
      buffer = win.buf,
      callback = function()
        vim.schedule(show_matches)
      end,
    })

    vim.keymap.set({ 'i', 'n' }, '<CR>', function()
      if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ 'selected' }).selected ~= -1 then
        vim.schedule(function()
          if win:valid() then
            win:execute('confirm')
          end
        end)
        return '<C-y>'
      end

      win:execute('confirm')
      return ''
    end, { buffer = win.buf, expr = true, nowait = true })
  end

  return FUNCTION
end
