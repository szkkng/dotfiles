vim.pack.add({
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/igorlfs/nvim-dap-view",
  "https://github.com/theHamsta/nvim-dap-virtual-text",
})

require("dap-view").setup({})
require("nvim-dap-virtual-text").setup({
  virt_text_pos = "eol",
})

local dap = require("dap")

dap.adapters.lldb = {
  type = "executable",
  command = "lldb-dap",
  name = "lldb",
}

dap.configurations.cpp = {
  {
    name = "Launch file",
    type = "lldb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
  {
    name = "Ableton Live",
    type = "lldb",
    request = "launch",
    program = "/Applications/Ableton Live 12 Suite.app",
    stopOnEntry = false,
  },
}

vim.fn.sign_define("DapBreakpoint", {
  text = "●",
  texthl = "DapBreakpoint",
})

vim.fn.sign_define("DapBreakpointCondition", {
  text = "●",
  texthl = "DapBreakpointCondition",
})

vim.fn.sign_define("DapLogPoint", {
  text = "◆",
  texthl = "DapLogPoint",
})

local dapview = require("dap-view")

dap.listeners.before.attach.dapview_config = function()
  dapview.open()
end

dap.listeners.before.launch.dapview_config = function()
  dapview.open()
end

dap.listeners.before.event_terminated.dapview_config = function()
  dapview.close()
end

dap.listeners.before.event_exited.dapview_config = function()
  dapview.close()
end

vim.keymap.set("n", "<leader>db", "<cmd>DapToggleBreakpoint<CR>")
vim.keymap.set("n", "<leader>dB", function()
  dap.clear_breakpoints()
end)

vim.keymap.set("n", "<leader>dr", "<cmd>DapContinue<CR>")
vim.keymap.set("n", "<leader>dq", "<cmd>DapTerminate<CR>")
vim.keymap.set("n", "<leader>d1", "<cmd>DapStepOver<CR>")
vim.keymap.set("n", "<leader>d2", "<cmd>DapStepInto<CR>")
vim.keymap.set("n", "<leader>d3", "<cmd>DapStepOut<CR>")

vim.keymap.set("n", "<leader>dl", function()
  require("fzf-lua").dap_breakpoints()
end)

vim.keymap.set("n", "<leader>dc", function()
  require("fzf-lua").dap_configurations()
end)

vim.keymap.set("n", "<leader>dv", function()
  require("fzf-lua").dap_variables()
end)

vim.keymap.set("n", "<leader>df", function()
  require("fzf-lua").dap_frames()
end)

vim.keymap.set("n", "<leader>dh", function()
  require("fzf-lua").dap_commands()
end)
