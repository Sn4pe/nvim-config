-- Port de neovim.nix (NixOS) al Mac: plugins con vim.pack (nvim 0.12) en vez de programs.neovim.
-- LSPs y formatters vienen de Homebrew; nvim detecta solo el fondo de la terminal (latte/mocha)
local gh = function(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  gh("neovim/nvim-lspconfig"),
  -- Con versión de tag, blink descarga su binario de fuzzy precompilado
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1") },
  gh("L3MON4D3/LuaSnip"),
  gh("rafamadriz/friendly-snippets"),
  gh("stevearc/conform.nvim"),
  gh("ibhagwan/fzf-lua"),
  gh("stevearc/oil.nvim"),
  gh("MagicDuck/grug-far.nvim"),
  gh("smjonas/inc-rename.nvim"),
  gh("windwp/nvim-autopairs"),
  gh("chrisgrieser/nvim-spider"),
  gh("lewis6991/gitsigns.nvim"),
  gh("nvim-mini/mini.diff"),
  -- La librería de diff que descarga va atada a la versión del plugin
  { src = gh("esmuellert/codediff.nvim"), version = vim.version.range("4") },
  gh("nvim-lualine/lualine.nvim"),
  gh("nvim-mini/mini.icons"),
  gh("folke/which-key.nvim"),
  gh("MeanderingProgrammer/render-markdown.nvim"),
  { src = gh("catppuccin/nvim"), name = "catppuccin" },
  gh("obsidian-nvim/obsidian.nvim"),
}, { confirm = false })

-- Lo que en Nix era nvim-treesitter.withPlugins; compila con tree-sitter-cli la primera vez
require("nvim-treesitter").install({
  "bash", "comment", "css", "csv", "dockerfile", "git_rebase", "gitattributes",
  "gitcommit", "gitignore", "graphql", "html", "javascript", "jsdoc", "json", "lua", "luadoc",
  "markdown", "markdown_inline", "nix", "python", "query", "regex", "requirements", "rust",
  "sql", "svelte", "toml", "tsx", "typescript", "vue", "yaml",
})

-- Lo que en NixOS fijaba la polarity de Stylix: la terminal de herdr no contesta a nvim cuando le
-- pregunta el fondo, así que sigue al modo claro/oscuro de macOS (catppuccin elige latte o mocha)
local appearance = vim.system({ "defaults", "read", "-g", "AppleInterfaceStyle" }, { text = true }):wait()
vim.o.background = vim.trim(appearance.stdout or "") == "Dark" and "dark" or "light"

-- @vue/typescript-plugin viene dentro de @vue/language-server
vim.g.vue_language_server = "/opt/homebrew/opt/vue-language-server/libexec/lib/node_modules/@vue/language-server"

require("config")
