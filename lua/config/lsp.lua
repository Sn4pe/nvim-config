local servers = {
  basedpyright = {
    settings = {
      basedpyright = {
        analysis = {
          diagnosticSeverityOverrides = { reportUndefinedVariable = false, reportUnusedVariable = false },
        },
      },
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
      },
    },
  },
  nil_ls = {},
  ruff = {},
  rust_analyzer = {},
  svelte = {},
  ts_ls = {
    filetypes = {
      "vue",
      "javascript",
      "javascriptreact",
      "javascript.jsx",
      "typescript",
      "typescriptreact",
      "typescript.tsx",
    },
    init_options = {
      -- Fuera de proyectos con typescript en node_modules: el de Homebrew es el 7 (Go), sin tsserver.
      -- Instalado con `npm i --prefix ~/.local/share/nvim/typescript5 typescript@5`
      tsserver = {
        fallbackPath = vim.fn.stdpath("data") .. "/typescript5/node_modules/typescript/lib",
      },
      plugins = {
        {
          languages = { "vue" },
          location = vim.g.vue_language_server,
          name = "@vue/typescript-plugin",
        },
      },
    },
    on_attach = function(client, _)
      client.server_capabilities.documentFormattingProvider = false
    end,
  },
  vue_ls = {},
  -- vscode-langservers-extracted y yaml-language-server
  jsonls = {},
  cssls = {},
  html = {},
  yamlls = {},
}

for server, config in pairs(servers) do
  vim.lsp.config(server, config)
  -- Solo los que están instalados: en el Mac no hay nil (no está en Homebrew)
  local cmd = vim.lsp.config[server].cmd
  if type(cmd) ~= "table" or vim.fn.executable(cmd[1]) == 1 then
    vim.lsp.enable(server)
  end
end
