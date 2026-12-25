local capabilities = require("blink.cmp").get_lsp_capabilities()

return {
  {
    "mfussenegger/nvim-jdtls",
    ft = { "java" },
    config = function()
      -- lazy runs config once, but jdtls must attach to every java buffer
      local function attach()
        local root_dir = vim.fs.root(0, { ".git", "mvnw", "gradlew" })
        -- one -data dir per project, jdtls instances cannot share one
        local project_name = vim.fn.fnamemodify(root_dir or vim.fn.getcwd(), ":t")
        local workspace_dir = vim.fn.expand("~/.local/share/jdtls-workspace/") .. project_name

        local debug_jar = "/nix/java-debug/com.microsoft.java.debug.plugin-*.jar"
        local bundles = vim.fn.glob(vim.fn.stdpath("data") .. debug_jar, true, true)

        -- jdtls runs on JDK 25, which older gradle wrappers cannot run on. Import with the JDK on PATH
        local java = vim.uv.fs_realpath(vim.fn.exepath("java"))
        local settings = {
          java = {
            import = { gradle = { java = { home = java and vim.fn.fnamemodify(java, ":h:h") } } },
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
        }

        local config = {
          capabilities = capabilities,
          -- the nix jdtls wrapper brings its own JDK and config directory
          cmd = { "jdtls", "--jvm-arg=-Xmx2g", "-data", workspace_dir },

          root_dir = root_dir,
          settings = settings,

          -- Language server `initializationOptions`
          -- You need to extend the `bundles` with paths to jar files
          -- if you want to use additional eclipse.jdt.ls plugins.
          --
          -- See https://github.com/mfussenegger/nvim-jdtls#java-debug-installation
          --
          -- If you don't plan on using the debugger or other eclipse.jdt.ls plugins you can remove this
          init_options = {
            bundles = bundles,
            settings = settings, -- the project import reads these at startup
          },
        }
        require("jdtls").start_or_attach(config)
      end

      vim.api.nvim_create_autocmd("FileType", { pattern = "java", callback = attach })
      attach()
    end,
  },
}
