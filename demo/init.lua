-- Minimal config to reproduce the dadbod-vertica.nvim schema tree for the
-- demo GIF. Loads this repo + dadbod + dadbod-ui from demo/deps, and points
-- the adapter at the stub vsql (demo/vsql) so no live Vertica is needed.
local root = vim.fn.getcwd()

vim.opt.runtimepath:prepend(root)
vim.opt.runtimepath:prepend(root .. "/demo/deps/vim-dadbod")
vim.opt.runtimepath:prepend(root .. "/demo/deps/vim-dadbod-ui")

vim.o.termguicolors = true
vim.o.swapfile = false
vim.o.hlsearch = false
vim.o.more = false
vim.o.cmdheight = 2

vim.g.dadbod_vertica_vsql = root .. "/demo/vsql"

vim.g.db_ui_use_nerd_fonts = 0
vim.g.db_ui_show_help = 0
vim.g.db_ui_auto_execute_table_helpers = 1
vim.g.db_ui_disable_info_notifications = 1
vim.g.db_ui_win_position = "left"
vim.g.db_ui_winwidth = 54

vim.g.dbs = {
  { name = "VMart (vertica)", url = "vertica://dbadmin@localhost:5433/VMart" },
}
