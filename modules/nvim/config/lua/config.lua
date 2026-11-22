vim.g.mapleader = " "

-- cycle through buffers
vim.keymap.set("n", "<leader><tab>", ":b<space><Tab>")

-- go to definition
vim.keymap.set('n', 'gd', vim.lsp.buf.definition)

-- format
vim.keymap.set("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, vim.opts)

-- code action
vim.keymap.set("n", "<leader>la", function() vim.lsp.buf.code_action() end, vim.opts)

-- diagnostic
vim.keymap.set("n", "<leader>k", function()
  vim.diagnostic.open_float(nil, {
    border = "rounded",
  })
end, vim.opts)

-- info
vim.keymap.set('n', 'K', function()
  vim.lsp.buf.hover({
    border = "rounded"
  })
end, { noremap = true, silent = true })

-- recording notification
vim.api.nvim_create_autocmd("RecordingEnter", {
  callback = function()
    vim.notify("Recording @" .. vim.fn.reg_recording(), vim.log.levels.INFO)
  end,
})
vim.api.nvim_create_autocmd("RecordingLeave", {
  callback = function()
    vim.notify("Stopped recording")
  end,
})

-- styles
vim.opt.termguicolors = true
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none", })
vim.opt.fillchars = { eob = " " }
vim.opt.number = true
vim.opt.termguicolors = true
vim.opt.shortmess = "IatIcCfsSFW"
vim.opt.cmdheight = 0
vim.opt.wrap = false

-- statusline
vim.o.statusline = " " .. vim.o.statusline .. " "

-- spaces
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true

-- behavior
vim.opt.clipboard:append("unnamedplus")
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- table formatter
local function table_format(opts)
  local l1, l2 = opts.line1, opts.line2
  local lines = vim.api.nvim_buf_get_lines(0, l1 - 1, l2, false)
  local sep = "^[%s|:%-]*%-[%s|:%-]*$"
  local has_sep = function() for _, l in ipairs(lines)
    do if l:match(sep) then return true end end
  end
  if not has_sep() then
    local ncols = select(2, lines[1]:gsub("|", "")) - 1
    vim.api.nvim_buf_set_lines(0, l1, l1, false, { "|" .. string.rep("---|", ncols) })
    l2 = l2 + 1
  end
  vim.cmd(l1 .. "," .. l2 .. [[!tr -s " " | column -t -s '|' -o '|']])
  lines = vim.api.nvim_buf_get_lines(0, l1 - 1, l2, false)
  for i, l in ipairs(lines) do
    if l:match(sep) then lines[i] = l:gsub(" ", "-"):gsub("|%-", "| "):gsub("%-|", " |") end
  end
  vim.api.nvim_buf_set_lines(0, l1 - 1, l2, false, lines)
end
vim.api.nvim_create_user_command("Table", table_format, { range = true })

-- writing mode
local function writing_mode()
  local opt = vim.opt_local
  opt.wrap = true
  opt.linebreak = true
  opt.breakindent = true
  opt.spell = true
  vim.keymap.set("n", "j", "gj", { buffer = true })
  vim.keymap.set("n", "k", "gk", { buffer = true })
  vim.keymap.set("n", "0", "g0", { buffer = true })
  vim.keymap.set("n", "$", "g$", { buffer = true })
  vim.keymap.set("n", "A", "g$a", { buffer = true })
  vim.keymap.set("n", "I", "g0i", { buffer = true })
end
vim.api.nvim_create_user_command("Writing", writing_mode, {})
