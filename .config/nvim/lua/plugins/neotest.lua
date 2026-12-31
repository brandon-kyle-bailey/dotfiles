local function find_jest_config(start_path)
  local path = vim.fs.normalize(start_path)
  local stat = vim.uv.fs_stat(path)
  local dir = stat and stat.type == "directory" and path or vim.fs.dirname(path)

  local config_names = {
    "jest.config.ts",
    "jest.config.js",
    "jest.config.mjs",
    "jest.config.cjs",
    "jest.config.json",
    "jest.unit.config.ts",
    "jest.integration.config.ts",
    "jest.e2e.config.ts",
  }

  while dir do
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

return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/neotest-jest",
    },
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}

      opts.adapters["neotest-jest"] = {
        jestCommand = function(path)
          local config = find_jest_config(path)

          if config then
            return "npx jest --config " .. vim.fn.shellescape(config)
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
      }
    end,
  },
}
