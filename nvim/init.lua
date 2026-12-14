require("config.lazy")

-- 端末の背景透過を配色変更後も維持する
local function use_terminal_background()
  vim.cmd("highlight Normal guibg=NONE ctermbg=NONE")
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("TerminalBackground", { clear = true }),
  callback = use_terminal_background,
})
use_terminal_background()

vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

vim.api.nvim_create_autocmd("FileType", {
  pattern = "json",
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

