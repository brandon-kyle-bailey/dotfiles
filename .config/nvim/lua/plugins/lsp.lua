return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      clangd = {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          -- 1. Expands query-driver to match Apple's toolchain and common Homebrew paths
          "--query-driver=/usr/bin/clang++,/usr/bin/g++,/opt/homebrew/bin/*",
          "--compile-commands-dir=.",
          -- 2. Forces clangd to look at macOS SDK frameworks if compilation databases miss them
          "--header-insertion=never",
        },
        filetypes = { "c", "cpp", "objc", "objcpp", "arduino" }, -- Includes Arduino files
      },
      vtsls = {
        settings = {
          typescript = {
            preferences = {
              importModuleSpecifier = "relative",
            },
          },
        },
      },
    },
  },
}
