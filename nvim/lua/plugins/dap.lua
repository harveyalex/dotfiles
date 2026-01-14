return {
  "mfussenegger/nvim-dap",
  config = function()
    local dap = require("dap")
    -- Override the Node adapter to use Mise's Node
    --    dap.adapters.node = {
    --      type = "server",
    --      host = "localhost",
    --      port = 13000,
    --      executable = {
    --        command = "/Users/alexharvey/.local/share/mise/installs/node/18.20.4/bin/node",
    --        args = {
    --          vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
    --          "13000",
    --        },
    --      },
    --    }
    -- Add configurations
    dap.configurations.javascript = {
      {
        type = "node",
        request = "launch",
        name = "Mocha Tests",
        program = "/Users/alexharvey/development/api/node_modules/mocha/bin/mocha",
        cwd = "/Users/alexharvey/development/api",
        env = {
          ["NODE_ENV"] = "test",
          ["LOG_LEVELS"] = "critical",
          ["MONGODB_URI"] = "mongodb://localhost:27017/lighthouse_api_test?directConnection=true",
          ["MONGODB_SSL"] = "false",
        },
        args = function()
          local extra_args = vim.fn.input("Extra Mocha Args: ")
          local base_args = {
            "--bail",
            "--exit",
            "--recursive",
            "test",
            "lib/**/*-test.js",
            "lib/**/*-test-deprecated.js",
            "--timeout",
            "999999",
          }
          if extra_args ~= "" then
            for _, arg in ipairs(vim.split(extra_args, " ")) do
              table.insert(base_args, arg)
            end
          end
          return base_args
        end,
        console = "integratedTerminal",
        sourceMaps = true,
        skipFiles = { "<node_internals>/**" },
      },
      {
        type = "node",
        request = "launch",
        name = "Launch Server with Args",
        program = "/Users/alexharvey/development/api/server.js",
        cwd = "/Users/alexharvey/development/api",
        runtimeExecutable = "/Users/alexharvey/.local/share/mise/installs/bun/1.1.26/bin/bun",
        args = function()
          local args = vim.fn.input("Args: ")
          return vim.split(args, " ")
        end,
        console = "integratedTerminal",
        sourceMaps = true,
        skipFiles = { "<node_internals>/**" },
      },
    }
  end,
}
