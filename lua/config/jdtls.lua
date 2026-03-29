local M = {}

function M.setup()
  local jdtls = require("jdtls")
  local home = os.getenv("HOME")

  -- Ruta donde mason instala jdtls
  local jdtls_path = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
  local launcher = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")

  -- Detecta el OS para el config correcto
  local os_config = "linux"
  if vim.fn.has("mac") == 1 then os_config = "mac" end
  if vim.fn.has("win32") == 1 then os_config = "win" end

  -- Workspace único por proyecto
  local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
  local workspace_dir = home .. "/.cache/jdtls/workspaces/" .. project_name

  local config = {
    cmd = {
      "java",                              -- usa Java 25 del PATH
      "-Declipse.application=org.eclipse.jdt.ls.core.id1",
      "-Dosgi.bundles.defaultStartLevel=4",
      "-Declipse.product=org.eclipse.jdt.ls.core.product",
      "-Dlog.level=ALL",
      "-Xmx2g",
      "--enable-preview",                  -- activa preview features de Java 25
      "--add-modules=ALL-SYSTEM",
      "--add-opens", "java.base/java.util=ALL-UNNAMED",
      "--add-opens", "java.base/java.lang=ALL-UNNAMED",
      "-jar", launcher,
      "-configuration", jdtls_path .. "/config_" .. os_config,
      "-data", workspace_dir,
    },

    root_dir = jdtls.setup.find_root({
      ".git", "mvnw", "gradlew", "pom.xml", "build.gradle"
    }),

    settings = {
      java = {
        configuration = {
          -- Fuerza Java 25
          runtimes = {
            {
              name = "JavaSE-25",
              path = vim.fn.trim(vim.fn.system("dirname $(dirname $(readlink -f $(which java)))")),
              default = true,
            },
          },
        },
        -- Soporte para Java 25 / Spring Boot
        sources = {
          organizeImports = {
            starThreshold = 9999,
            staticStarThreshold = 9999,
          },
        },
        completion = {
          favoriteStaticMembers = {
            "org.junit.Assert.*",
            "org.junit.jupiter.api.Assertions.*",
            "org.mockito.Mockito.*",
          },
          importOrder = {
            "java", "javax", "jakarta", "org", "com",
          },
        },
        eclipse = { downloadSources = true },
        maven  = { downloadSources = true },
        implementationsCodeLens = { enabled = true },
        referencesCodeLens     = { enabled = true },
        format = { enabled = true },
      },
    },

    -- Capabilities: conecta con nvim-cmp
    capabilities = require("cmp_nvim_lsp").default_capabilities(),

    on_attach = function(client, bufnr)
      -- Keymaps específicos para Java
      local map = function(k, f, d)
        vim.keymap.set("n", k, f, { buffer = bufnr, desc = d })
      end

      map("gd",  vim.lsp.buf.definition,       "Ir a definición")
      map("gr",  vim.lsp.buf.references,        "Ver referencias")
      map("K",   vim.lsp.buf.hover,             "Documentación")
      map("<leader>rn", vim.lsp.buf.rename,     "Renombrar")
      map("<leader>ca", vim.lsp.buf.code_action,"Acciones de código")
      map("<leader>fo", vim.lsp.buf.format,     "Formatear")

      -- Extras de nvim-jdtls
      map("<leader>ji", jdtls.organize_imports,          "Organizar imports")
      map("<leader>jt", jdtls.test_nearest_method,       "Testear método")
      map("<leader>jT", jdtls.test_class,                "Testear clase")
      map("<leader>je", jdtls.extract_variable,          "Extraer variable")
      map("<leader>jm", jdtls.extract_method,            "Extraer método")

      -- Activa codelens (muestra refs encima de métodos)
      vim.lsp.codelens.refresh()
      vim.api.nvim_create_autocmd("BufWritePost", {
        buffer = bufnr,
        callback = vim.lsp.codelens.refresh,
      })
    end,
  }

  jdtls.start_or_attach(config)
end

return M
