local capabilities = require("blink.cmp").get_lsp_capabilities()

return {
  {
    "mfussenegger/nvim-jdtls",
    ft = { "java" },
    config = function()
      local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
      local workspace_dir = vim.fn.expand("~/.local/share/jdtls-workspace/") .. project_name

      local config = {
        capabilities = capabilities,
        -- the nix jdtls wrapper brings its own JDK and config directory
        cmd = { "jdtls", "--jvm-arg=-Xmx2g", "-data", workspace_dir },

        root_dir = vim.fs.root(0, { ".git", "mvnw", "gradlew" }),
        settings = {
          java = {},
          signatureHelp = { enabled = true },
          completion = {
            favoriteStaticMembers = {
              "org.hamcrest.MatcherAssert.assertThat",
              "org.hamcrest.Matchers.*",
              "org.hamcrest.CoreMatchers.*",
              "org.junit.jupiter.api.Assertions.*",
              "java.util.Objects.requireNonNull",
              "java.util.Objects.requireNonNullElse",
              "org.mockito.Mockito.*",
            },
            filteredTypes = {
              "com.sun.*",
              "io.micrometer.shaded.*",
              "java.awt.*",
              "jdk.*",
              "sun.*",
            },
          },
        },

        -- Language server `initializationOptions`
        -- You need to extend the `bundles` with paths to jar files
        -- if you want to use additional eclipse.jdt.ls plugins.
        --
        -- See https://github.com/mfussenegger/nvim-jdtls#java-debug-installation
        --
        -- If you don't plan on using the debugger or other eclipse.jdt.ls plugins you can remove this
        init_options = {
          bundles = vim.fn.glob(
            vim.fn.stdpath("data") .. "/nix/java-debug/com.microsoft.java.debug.plugin-*.jar",
            true,
            true
          ),
        },
      }
      require("jdtls").start_or_attach(config)
    end,
  },
}
