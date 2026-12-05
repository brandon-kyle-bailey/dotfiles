local function find_jest_config(start_path)
  local dir = vim.fs.dirname(start_path)

  local config_names = {
    "jest.config.ts",
    "jest.config.js",
    "jest.config.json",

    "jest.unit.config.ts",
    "jest.integration.config.ts",
    "jest.e2e.config.ts",
  }

  while dir and dir ~= "/" do
    for _, name in ipairs(config_names) do
      local candidate = dir .. "/" .. name

      if vim.uv.fs_stat(candidate) then
        return candidate
      end
    end

    local parent = vim.fs.dirname(dir)

    if parent == dir then
      break
    end

    dir = parent
  end
end
---@diagnostic disable: missing-fields
return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",

      -- Adapters
      "nvim-neotest/neotest-python",
      "nvim-neotest/neotest-jest",
      "fredrikaverpil/neotest-golang",
    },
    config = function()
      require("neotest").setup({
        adapters = {
          -- JavaScript / TypeScript
          require("neotest-jest")({
            jestCommand = function(path)
              local config = find_jest_config(path)

              if config then
                return "npx jest --config " .. config
              end

              return "npx jest"
            end,

            cwd = function(path)
              local config = find_jest_config(path)

              if config then
                return vim.fs.dirname(config)
              end

              return vim.fn.getcwd()
            end,
          }),
          -- Python
          require("neotest-python")({
            runner = "pytest",
          }),

          -- Go
          require("neotest-golang")({
            go_test_args = { "-v", "-count=1" },
          }),
        },
      })
    end,
  },
}
