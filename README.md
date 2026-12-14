# Config de Neovim

Para Neovim 0.13 en macOS. Los plugins se gestionan con `vim.pack` (nativo, sin lazy.nvim) y
quedan fijados en `nvim-pack-lock.json`. Los LSP y formatters vienen de Homebrew.

`<leader>` es `Espacio`. Pulsa `Espacio` y espera: which-key enseña los grupos.

## Estructura

| Archivo                  | Qué hace                                                       |
| ------------------------ | -------------------------------------------------------------- |
| `init.lua`               | Plugins (`vim.pack.add`), gramáticas de treesitter, fondo claro/oscuro |
| `lua/config/options.lua` | Opciones y mensajes (ui2)                                      |
| `lua/config/keymaps.lua` | Mapeos generales, toggles y contexto para el agente            |
| `lua/config/plugins.lua` | Setup y mapeos de cada plugin, grupos de which-key             |
| `lua/config/autocmds.lua`| Autocomandos                                                   |
| `lua/config/lsp.lua`     | Servidores LSP                                                 |
| `lua/config/obsidian.lua`| obsidian.nvim (solo si hay vaults en la app de Obsidian)       |
| `lua/config/lazygit.lua` | lazygit flotante que abre archivos en este nvim                |
| `lua/config/utils.lua`   | Ventana flotante y copiar rutas / código para el agente        |

Actualizar plugins: `:packupdate`.

## Plugins

| Plugin                                                                              | Para qué                                              |
| ----------------------------------------------------------------------------------- | ----------------------------------------------------- |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)               | Instala gramáticas (resaltado e indentación)          |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)                          | Configuración base de los LSP                         |
| [blink.cmp](https://github.com/saghen/blink.cmp)                                    | Autocompletado                                        |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) + [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) | Snippets          |
| [conform.nvim](https://github.com/stevearc/conform.nvim)                            | Formatea al guardar                                   |
| [fzf-lua](https://github.com/ibhagwan/fzf-lua)                                      | Buscador (archivos, grep, buffers…) y `vim.ui.select` |
| [oil.nvim](https://github.com/stevearc/oil.nvim)                                    | Explorador de archivos editable como un buffer        |
| [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim)                         | Buscar y reemplazar en el proyecto                    |
| [inc-rename.nvim](https://github.com/smjonas/inc-rename.nvim)                       | Renombrar con LSP viendo el cambio en vivo            |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs)                          | Cierra paréntesis, comillas…                          |
| [nvim-spider](https://github.com/chrisgrieser/nvim-spider)                          | `w` `e` `b` `ge` por subpalabras (camelCase, snake_case) |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)                         | Cambios de git en el margen y acciones por hunk       |
| [mini.diff](https://github.com/nvim-mini/mini.diff)                                 | Overlay de diff y colores en los números de línea     |
| [codediff.nvim](https://github.com/esmuellert/codediff.nvim)                        | Vista de diff e historial                             |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)                        | Barra de estado                                       |
| [mini.icons](https://github.com/nvim-mini/mini.icons)                               | Iconos                                                |
| [which-key.nvim](https://github.com/folke/which-key.nvim)                           | Menú de atajos agrupados                              |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)| Renderiza markdown dentro del buffer                  |
| [catppuccin](https://github.com/catppuccin/nvim)                                    | Tema (latte / mocha según el modo de macOS)           |
| [obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim)                     | Notas de Obsidian                                     |

Incluidos en Neovim: undotree (`:packadd nvim.undotree`) y ui2 para los mensajes.

## Atajos

Modo `n` (normal) salvo que se diga otro.

### Teclado español

| Teclas | Hace          |
| ------ | ------------- |
| `ñ`    | `:`           |
| `-`    | `/`           |
| `ç`    | `]` (ej. `çc` siguiente hunk, `çd` siguiente diagnóstico) |
| `Ç`    | `[`           |

### Generales

| Teclas                  | Modo | Hace                                   |
| ----------------------- | ---- | -------------------------------------- |
| `<C-h/j/k/l>`           | n, v | Ir a la ventana izquierda/abajo/arriba/derecha |
| `<C-d>` / `<C-u>`       | n    | Media página abajo/arriba, centrado    |
| `n` / `N`               | n    | Siguiente/anterior resultado, centrado |
| `gd`                    | n    | Ir a la definición                     |
| `]c` / `[c`             | n    | Siguiente/anterior hunk (mini.diff)    |
| `<leader>y` / `<leader>p` | n, v | Copiar / pegar con el portapapeles del sistema |

### Autocompletado (modo insert)

| Teclas              | Hace                                     |
| ------------------- | ---------------------------------------- |
| `<C-Space>`         | Abrir menú / mostrar u ocultar documentación |
| `<Tab>` / `<S-Tab>` | Siguiente/anterior opción o salto de snippet |
| `<CR>`              | Aceptar                                  |
| `<C-c>`             | Cerrar menú                              |
| `<C-j>` / `<C-k>`   | Scroll de la documentación               |

### `<leader>a` Contexto para el agente

| Teclas       | Modo | Hace                                   |
| ------------ | ---- | -------------------------------------- |
| `<leader>af` | n    | Copiar `ruta/relativa#Llínea`          |
| `<leader>ap` | n    | Copiar `/ruta/absoluta#Llínea`         |
| `<leader>ac` | x    | Copiar la selección como bloque de código Markdown |

### `<leader>b` Buffers

| Teclas       | Hace             |
| ------------ | ---------------- |
| `<leader>bb` | Lista de buffers |

### `<leader>c` Code

| Teclas       | Modo | Hace                               |
| ------------ | ---- | ---------------------------------- |
| `<leader>ca` | n    | Code actions                       |
| `<leader>cr` | n    | Renombrar (parte de la palabra actual) |
| `<leader>cR` | n    | Renombrar (desde vacío)            |
| `<leader>cf` | n, x | Formatear                          |
| `<leader>cd` | n    | Diagnóstico de la línea            |
| `<leader>cD` | n    | Diagnósticos del archivo           |
| `<leader>cj` | n    | Siguiente diagnóstico (warn+)      |
| `<leader>ck` | n    | Diagnóstico anterior (warn+)       |

### `<leader>e` Explorador

| Teclas      | Hace                 |
| ----------- | -------------------- |
| `<leader>e` | Oil en ventana flotante |

### `<leader>f` Find

| Teclas       | Hace                        |
| ------------ | --------------------------- |
| `<leader>ff` | Archivos                    |
| `<leader>fg` | Grep en el proyecto         |
| `<leader>fw` | Grep de la palabra del cursor |
| `<leader>fo` | Archivos recientes          |
| `<leader>fh` | Ayuda                       |
| `<leader>fk` | Atajos                      |
| `<leader>f.` | Reanudar la última búsqueda |
| `<leader>fr` | Buscar y reemplazar (grug-far) |

### `<leader>g` Git

| Teclas       | Hace                         |
| ------------ | ---------------------------- |
| `<leader>gd` | Vista de diff (CodeDiff)     |
| `<leader>gh` | Historial del archivo        |
| `<leader>gH` | Historial del repo           |

### `<leader>h` Hunks de git

| Teclas       | Modo | Hace                          |
| ------------ | ---- | ----------------------------- |
| `<leader>hj` | n    | Siguiente hunk                |
| `<leader>hk` | n    | Hunk anterior                 |
| `<leader>hs` | n    | Preparar / quitar hunk        |
| `<leader>hs` | x    | Preparar las líneas seleccionadas |
| `<leader>hr` | n    | Descartar hunk                |
| `<leader>hr` | x    | Descartar las líneas seleccionadas |
| `<leader>hS` | n    | Preparar / quitar el archivo  |
| `<leader>hR` | n    | Descartar el archivo          |
| `<leader>hp` | n    | Ver hunk                      |
| `<leader>hi` | n    | Ver hunk en línea             |
| `<leader>hb` | n    | Blame de la línea             |
| `<leader>hB` | n    | Blame del archivo             |
| `<leader>hd` | n    | Overlay de diff (mini.diff)   |

### `<leader>l` Launch

| Teclas       | Hace    |
| ------------ | ------- |
| `<leader>lg` | Lazygit |

### `<leader>o` Obsidian

| Teclas       | Modo | Hace                                  |
| ------------ | ---- | ------------------------------------- |
| `<leader>of` | n    | Buscar nota                           |
| `<leader>og` | n    | Grep en las notas                     |
| `<leader>od` | n    | Nota de hoy                           |
| `<leader>ow` | n    | Cambiar de vault                      |
| `<leader>ox` | n, v | Marcar checkbox (solo dentro de una nota) |

### `<leader>u` Toggles

| Teclas       | Hace                         |
| ------------ | ---------------------------- |
| `<leader>uw` | Ajuste de línea (wrap)       |
| `<leader>us` | Corrector ortográfico        |
| `<leader>ul` | Diagnósticos en líneas virtuales |
| `<leader>uh` | Inlay hints                  |
| `<leader>um` | Renderizar markdown          |
| `<leader>uu` | Undotree                     |

### `<leader>w` Windows

Atajo a `<C-w>`: `<leader>w` y la tecla de ventana que quieras (`s` dividir, `v` dividir en
vertical, `q` cerrar, `o` cerrar las demás, `=` igualar tamaños…). which-key enseña todas.
