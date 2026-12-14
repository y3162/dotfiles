local function set_git_highlights()
  vim.api.nvim_set_hl(0, "NeoTreeGitAdded", { fg = "#73c991" })
  vim.api.nvim_set_hl(0, "NeoTreeGitModified", { fg = "#e2c08d" })
  vim.api.nvim_set_hl(0, "NeoTreeGitDeleted", { fg = "#c74e39" })
  vim.api.nvim_set_hl(0, "NeoTreeGitUntracked", { fg = "#73c991" })
end

return {
  "nvim-neo-tree/neo-tree.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  init = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("NeoTreeGitHighlights", { clear = true }),
      callback = set_git_highlights,
    })
    set_git_highlights()
  end,
  opts = {
    enable_git_status = true,
    default_component_configs = {
      name = {
        use_git_status_colors = true,
      },
    },
  },
}
