local utils = require("config.utils")

vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Teclado es: ñ es la tecla del ; inglés, - la del / y ç/Ç sustituyen a ]/[ (AltGr)
vim.keymap.set({ "n", "x" }, "ñ", ":")
vim.keymap.set({ "n", "x", "o" }, "-", "/")
vim.keymap.set({ "n", "x", "o" }, "ç", "]", { remap = true })
vim.keymap.set({ "n", "x", "o" }, "Ç", "[", { remap = true })

local function getDiagnosticJumpFunction(count)
  return function()
    vim.diagnostic.jump({
      count = count,
      severity = {
        min = vim.diagnostic.severity.WARN,
      },
      wrap = true,
    })
  end
end

-- Keep screen centered on jumps
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Split navigation
vim.keymap.set({ "n", "v" }, "<C-h>", "<C-w>h")
vim.keymap.set({ "n", "v" }, "<C-j>", "<C-w>j")
vim.keymap.set({ "n", "v" }, "<C-k>", "<C-w>k")
vim.keymap.set({ "n", "v" }, "<C-l>", "<C-w>l")

-- LSP
vim.keymap.set({ "n" }, "gd", vim.lsp.buf.definition, { desc = "Go to definition under cursor" })
-- j/k y no ]d/[d: con teclado español los corchetes van con AltGr
vim.keymap.set({ "n" }, "<leader>cj", getDiagnosticJumpFunction(1), { desc = "Next diagnostic (warn+)" })
vim.keymap.set({ "n" }, "<leader>ck", getDiagnosticJumpFunction(-1), { desc = "Previous diagnostic (warn+)" })
vim.keymap.set({ "n" }, "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })

-- Launch
vim.keymap.set({ "n" }, "<leader>lg", require("config.lazygit").open, { desc = "Lazygit" })

-- Contexto para el agente
-- En <leader>a y no <leader>y: <leader>y{motion} es copiar al portapapeles
vim.keymap.set("n", "<leader>af", function()
  utils.yank_path_with_line(":.")
end, { desc = "Copy relative path#Lline" })
vim.keymap.set("n", "<leader>ap", function()
  utils.yank_path_with_line(":p")
end, { desc = "Copy absolute path#Lline" })
vim.keymap.set("x", "<leader>ac", "<Esc><Cmd>lua require('config.utils').copy_as_codeblock()<CR>", {
  desc = "Copy selection as a Markdown code block",
})

-- Toggles
vim.keymap.set("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "Wrap" })
vim.keymap.set("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
end, { desc = "Spell" })
vim.keymap.set("n", "<leader>ul", function()
  vim.diagnostic.config({ virtual_lines = not vim.diagnostic.config().virtual_lines })
end, { desc = "Diagnostic virtual lines" })
vim.keymap.set("n", "<leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Inlay hints" })
vim.keymap.set("n", "<leader>uu", function()
  vim.cmd.packadd("nvim.undotree")
  vim.cmd.Undotree()
end, { desc = "Undotree" })

-- Clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to system's clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system's clipboard" })
