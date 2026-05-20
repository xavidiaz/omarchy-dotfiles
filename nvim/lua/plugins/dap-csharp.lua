return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")

      dap.adapters.coreclr = {
        type = "executable",
        command = "netcoredbg",
        args = { "--interpreter=vscode" },
      }

      dap.configurations.cs = {
        {
          type = "coreclr",
          name = "launch - netcoredbg",
          request = "launch",
          program = function()
            local cwd = vim.fn.getcwd()
            local project = vim.fn.fnamemodify(cwd, ":t")
            local glob = vim.fn.glob(cwd .. "/bin/Debug/*/", true, true)
            local framework = glob[1] or (cwd .. "/bin/Debug/net10.0/")
            return framework .. project .. ".dll"
          end,
        },
      }
    end,
  },
}
