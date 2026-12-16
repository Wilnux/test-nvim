# test-nvim

Configuración personal de **Neovim** basada en [LazyVim](https://lazyvim.org), pensada para funcionar en **cualquier distribución Linux** (Arch, Omarchy, Fedora, Ubuntu...), sin depender de Omarchy.

```
nvim/      → configuración de Neovim (va en ~/.config/nvim)
kitty/     → kitty.conf base
docs/      → guías de terminal: ghostty.md, kitty.md, tmux.md
```

## Requisitos

- **Neovim 0.11 o superior**
- `git`, `curl`, un compilador C (`gcc`), `tree-sitter-cli`
- `ripgrep` y `fd` (búsquedas), `lazygit` (opcional)
- `node` + `npm` (LSP de TypeScript/Angular/Astro/Tailwind y `live-server`)
- Una [Nerd Font](https://www.nerdfonts.com/) en la terminal
- Para imágenes: kitty, Ghostty o WezTerm + ImageMagick (ver `docs/`)

| Distribución | Comando |
|---|---|
| Arch / Omarchy | `sudo pacman -S neovim git gcc ripgrep fd lazygit nodejs npm tree-sitter-cli imagemagick` |
| Fedora | `sudo dnf install neovim git gcc ripgrep fd-find lazygit nodejs npm ImageMagick` |
| Ubuntu / Debian | `sudo apt install git gcc ripgrep fd-find nodejs npm imagemagick` (Neovim reciente desde <https://github.com/neovim/neovim/releases>) |

## Instalación

```bash
# 1. Respaldar la configuración actual (si existe)
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak

# 2. Clonar el repositorio y enlazar la carpeta nvim
git clone https://github.com/Wilnux/test-nvim.git ~/test-nvim
ln -s ~/test-nvim/nvim ~/.config/nvim

# 3. Abrir Neovim: lazy.nvim instala todo solo
nvim
```

Dentro de Neovim, la primera vez:

```vim
:Lazy sync
:Mason        " espera a que terminen de instalarse los LSP
:checkhealth  " revisa que no falte nada
```

## Qué incluye

### Extras de LazyVim (`nvim/lazyvim.json`)

`neo-tree`, `luasnip`, `angular`, `astro`, `markdown`, `tailwind`, `typescript`. Se activan/desactivan con `:LazyExtras`.

### Archivos propios

| Archivo | Qué hace |
|---|---|
| `lua/config/keymaps.lua` | Atajos personales (`<leader>q`, `<leader>sv`, `<leader>sh`, `<leader>` + flechas, `<leader>w=`, `<leader>wc`) |
| `lua/config/options.lua` | Sin números relativos, sin autoformato al guardar, raíz del proyecto = `cwd` |
| `lua/plugins/themes.lua` | Tema `kanagawa-dragon` transparente + otros temas para probar con `<leader>uC` |
| `plugin/after/transparency.lua` | Fondo transparente en todas las ventanas (también al cambiar de tema) |
| `lua/plugins/dash.lua` | Dashboard con el logo WILNUX |
| `lua/plugins/github.lua` | gitsigns con blame en línea + diffview |
| `lua/plugins/image.lua` | Imágenes con `snacks.image` (`<leader>ui`) |
| `lua/plugins/linting.lua` | nvim-lint con `squawk` para SQL |
| `lua/plugins/live-server.lua` | Live Server en el puerto 5500 |
| `lua/plugins/render-markdown.lua` | Estilo de render de Markdown |
| `lua/plugins/snippets.lua` | LuaSnip + friendly-snippets + tus snippets en `~/.config/nvim/snippets/` |
| `lua/plugins/search.lua` | `<leader>fw` buscar palabra en todo el proyecto |
| `lua/plugins/vim-slime.lua` | `<leader>r` enviar línea/selección a la terminal |

> Nota: en buffers con LSP, LazyVim usa `<C-k>` en modo insert para la ayuda de firma, que tiene prioridad sobre el `<C-k>` de LuaSnip.

## Terminal

- [docs/kitty.md](docs/kitty.md) — kitty + imágenes
- [docs/ghostty.md](docs/ghostty.md) — Ghostty + imágenes
- [docs/tmux.md](docs/tmux.md) — tmux (Oh My Tmux!, prefijo `Ctrl + s`, imágenes dentro de tmux)
