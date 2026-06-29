return {
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      if not dap.adapters["pwa-node"] then
        require("dap").adapters["pwa-node"] = {
          type = "server",
          host = "localhost",
          port = "${port}",
          executable = {
            command = "node",
            args = {
              vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
              "${port}",
            },
          },
        }
      end

      for _, lang in ipairs({ "typescript", "typescriptreact", "javascript", "javascriptreact" }) do
        if not dap.configurations[lang] then
          dap.configurations[lang] = {}
        end
        vim.list_extend(dap.configurations[lang], {
          {
            type = "pwa-node",
            request = "launch",
            name = "Next.js: debug server-side (npm run dev)",
            runtimeExecutable = "npm",
            runtimeArgs = { "run", "dev" },
            cwd = "${workspaceFolder}",
            console = "integratedTerminal",
            sourceMaps = true,
            skipFiles = { "<node_internals>/**", "node_modules/**" },
            resolveSourceMapLocations = {
              "${workspaceFolder}/**",
              "!**/node_modules/**",
            },
          },
        })
      end
    end,
  },
}
