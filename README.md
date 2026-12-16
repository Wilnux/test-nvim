# 💤 Configuración de Neovim de Wilnux

Configuración de **Neovim** lista para usar, basada en [LazyVim](https://lazyvim.org).
Funciona en cualquier Linux: **Arch, Omarchy, Fedora, Ubuntu, Debian**...

Incluye: autocompletado, explorador de archivos, búsqueda rápida, git, soporte para
**JavaScript/TypeScript, Angular, Astro, Tailwind, HTML/CSS y Markdown**, tema
transparente y vista de imágenes dentro del editor.

---

## 1. Instala lo necesario

Copia el comando de tu sistema y pégalo en la terminal.

**Arch / Omarchy / Manjaro**
```bash
sudo pacman -S --needed neovim git gcc make unzip ripgrep fd nodejs npm tree-sitter-cli lazygit imagemagick
```

**Fedora**
```bash
sudo dnf install neovim git gcc make unzip ripgrep fd-find nodejs npm ImageMagick
sudo npm install -g tree-sitter-cli
```

**Ubuntu / Debian**
```bash
sudo apt install git gcc make unzip ripgrep fd-find nodejs npm imagemagick
sudo snap install nvim --classic     # la versión de apt es muy antigua
sudo npm install -g tree-sitter-cli
```

Comprueba que tienes **Neovim 0.11 o más nuevo**:
```bash
nvim --version
```

### Una fuente con íconos (Nerd Font)

Sin ella verás cuadros `□` en lugar de íconos.

1. Descarga una de <https://www.nerdfonts.com/font-downloads> (por ejemplo **JetBrainsMono Nerd Font**).
2. Descomprímela en `~/.local/share/fonts` y ejecuta `fc-cache -fv`.
3. Elígela como fuente en tu terminal.

> En Arch/Omarchy: `sudo pacman -S ttf-jetbrains-mono-nerd`

---

## 2. Instala la configuración

```bash
# Guarda tu configuración anterior (si tenías una)
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null

# Descarga esta configuración
git clone https://github.com/Wilnux/test-nvim.git ~/test-nvim
ln -s ~/test-nvim/nvim ~/.config/nvim
```

---

## 3. Abre Neovim por primera vez

```bash
nvim
```

- La primera vez **tarda un par de minutos**: se descargan los plugins solos. Espera a que termine.
- Cuando acabe, cierra con `:q` y vuelve a abrir `nvim`.
- Escribe `:Mason` para ver cómo se instalan los lenguajes (LSP). Espera a que terminen.
- Si algo falla, escribe `:checkhealth` y revisa lo que salga en rojo.

---

## 4. Primeros pasos

La tecla **líder** (`<leader>`) es la **barra espaciadora**.

> 💡 **Presiona `Espacio` y espera un segundo**: aparece un menú con todos los atajos.

| Atajo | Qué hace |
|---|---|
| `Espacio` `Espacio` | Buscar archivos |
| `Espacio` `e` | Abrir/cerrar el explorador de archivos |
| `Espacio` `/` | Buscar texto en el proyecto |
| `Espacio` `f` `w` | Buscar una palabra en todo el proyecto |
| `Ctrl` + `s` | Guardar |
| `Espacio` `q` | Cerrar el archivo actual |
| `Espacio` `s` `v` / `s` `h` | Dividir la pantalla vertical / horizontal |
| `Espacio` + flechas | Moverse entre divisiones |
| `Ctrl` + `/` | Abrir una terminal |
| `Espacio` `g` `g` | Git con lazygit (si lo instalaste) |
| `Espacio` `u` `C` | Cambiar de tema |
| `Espacio` `u` `i` | Ver la imagen bajo el cursor |
| `g` `d` | Ir a la definición (en código) |
| `K` | Ver documentación (en código) |
| `Espacio` `c` `a` | Acciones de código (arreglos rápidos) |
| `Espacio` `l` | Administrar plugins (Lazy) |
| `:q` | Salir |

¿Nuevo en Vim? Escribe `:Tutor` dentro de Neovim para un tutorial de 30 minutos.

---

## 5. Actualizar

```bash
cd ~/test-nvim && git pull
```
Luego abre `nvim` y escribe `:Lazy sync`.

---

## Más información

- [docs/personalizacion.md](docs/personalizacion.md) — qué trae la configuración y cómo cambiarla
- [docs/kitty.md](docs/kitty.md) — terminal kitty (recomendada para ver imágenes)
- [docs/ghostty.md](docs/ghostty.md) — terminal Ghostty
- [docs/tmux.md](docs/tmux.md) — tmux
- [Documentación de LazyVim](https://lazyvim.org)

## Desinstalar

```bash
rm ~/.config/nvim
rm -rf ~/test-nvim ~/.local/share/nvim ~/.local/state/nvim ~/.cache/nvim
# y si guardaste la anterior:
mv ~/.config/nvim.bak ~/.config/nvim
```
