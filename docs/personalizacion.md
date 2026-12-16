# Personalización: qué trae esta configuración

Esta configuración es [LazyVim](https://lazyvim.org) + algunos ajustes propios. Todo lo propio está dentro de la carpeta `nvim/`.

## Estructura

```
nvim/
├── init.lua                  → arranca lazy.nvim y LazyVim
├── lazyvim.json              → extras de LazyVim activados
├── lua/config/
│   ├── keymaps.lua           → atajos propios
│   ├── options.lua           → opciones del editor
│   └── lazy.lua              → instalación de plugins
├── lua/plugins/              → un archivo por plugin o ajuste
└── plugin/after/
    └── transparency.lua      → fondo transparente
```

## Extras de LazyVim (`nvim/lazyvim.json`)

`neo-tree`, `luasnip`, `angular`, `astro`, `markdown`, `tailwind`, `typescript`.

Para activar o desactivar extras: abre Neovim y escribe `:LazyExtras` (marca/desmarca con `x`).

## Archivos propios

| Archivo | Qué hace |
|---|---|
| `lua/config/keymaps.lua` | Atajos personales (`<leader>q`, `<leader>sv`, `<leader>sh`, `<leader>` + flechas, `<leader>w=`, `<leader>wc`) |
| `lua/config/options.lua` | Sin números relativos, sin autoformato al guardar, raíz del proyecto = carpeta actual |
| `lua/plugins/themes.lua` | Tema `kanagawa-dragon` transparente + otros temas para probar con `<leader>uC` |
| `plugin/after/transparency.lua` | Fondo transparente en todas las ventanas (también al cambiar de tema) |
| `lua/plugins/dash.lua` | Pantalla de inicio con el logo WILNUX |
| `lua/plugins/github.lua` | Muestra quién cambió cada línea (git blame) + historial con diffview |
| `lua/plugins/image.lua` | Ver imágenes dentro de Neovim (`<leader>ui`) |
| `lua/plugins/linting.lua` | Revisión de SQL con `squawk` |
| `lua/plugins/live-server.lua` | Live Server en el puerto 5500 (`:LiveServerStart`) |
| `lua/plugins/render-markdown.lua` | Markdown con mejor aspecto |
| `lua/plugins/snippets.lua` | Snippets (friendly-snippets + los tuyos en `~/.config/nvim/snippets/`) |
| `lua/plugins/search.lua` | `<leader>fw` buscar palabra en todo el proyecto |
| `lua/plugins/vim-slime.lua` | `<leader>r` enviar línea/selección a la terminal |

## Cambios frente a LazyVim por defecto

Estos atajos propios reemplazan algunos de LazyVim:

| Atajo | En esta config | En LazyVim normal |
|---|---|---|
| `<leader>q` | Cerrar buffer | Grupo "salir / sesión" |
| `<leader>sh` | Dividir horizontal | Buscar en la ayuda |

Si prefieres los de LazyVim, borra esas líneas en `lua/config/keymaps.lua`.

> Nota: en archivos con LSP, `Ctrl + k` en modo insertar muestra la ayuda de la función (tiene prioridad sobre el `Ctrl + k` de los snippets).

## Cambiar el tema

1. Prueba temas en vivo con `<leader>uC`.
2. Para dejar uno fijo, cambia el nombre en `lua/plugins/themes.lua`:

```lua
opts = { colorscheme = "tokyonight" },
```
