# Ghostty (imágenes en Neovim + tmux)

Guía para que **Neovim (LazyVim)** muestre imágenes dentro del editor usando **Ghostty**, también dentro de **tmux**. Funciona en cualquier distribución Linux.

> ⚠️ Ghostty, kitty y WezTerm soportan el **protocolo gráfico de kitty**. Terminales como **foot**, **alacritty** o **gnome-terminal** no lo soportan.
> Si al abrir una imagen en nvim ves `terminal does not support the kitty graphics protocol`, estás en una de esas terminales.


## 1. Instalar Ghostty

| Distribución | Comando |
|---|---|
| Arch / Omarchy | `sudo pacman -S ghostty` |
| Fedora | `sudo dnf copr enable pgdev/ghostty && sudo dnf install ghostty` |
| Ubuntu / Debian | ver <https://ghostty.org/docs/install/binary> |

### Comprobar en qué terminal estás

```bash
echo $TERM            # en Ghostty debe salir: xterm-ghostty
ps -o comm= -p $(ps -o ppid= -p $$)   # muestra el proceso padre (ghostty / foot / ...)
```

### Ponerla como terminal por defecto

Depende del escritorio:

- **Omarchy**: `omarchy default terminal ghostty` (afecta a `Super + Enter`).
- **GNOME / Ubuntu**: `sudo update-alternatives --config x-terminal-emulator`.
- **Hyprland / Sway / i3**: cambia la variable `$terminal` en tu configuración.


## 2. Configuración de Ghostty

### Ruta: `~/.config/ghostty/config`

Ghostty soporta el protocolo gráfico de kitty **de serie**, no hay que activarlo. Solo se añade el límite de memoria para imágenes:

```ini
# Imágenes en terminal (protocolo gráfico de kitty), usado por Neovim (snacks.image)
# Límite de memoria para imágenes (por pantalla).
image-storage-limit = 320000000

# Opcional: transparencia (la config de nvim deja el fondo transparente)
background-opacity = 0.9
```

### Validar y recargar

```bash
ghostty +validate-config
```

Luego cierra y abre Ghostty (o recarga con `Ctrl + Shift + ,`).


## 3. Imágenes en Neovim (snacks.image)

Se usa **`snacks.image`**, que ya viene con LazyVim: no necesita luarocks ni la librería `magick` de Lua y detecta tmux solo. La configuración está en `nvim/lua/plugins/image.lua`.

### Requisitos

- Ghostty (o kitty / WezTerm)
- **ImageMagick** (`magick`) para convertir formatos
- **libheif** para abrir `.avif`
- Opcional: `ghostscript` (PDF), `tectonic` o `pdflatex` (fórmulas LaTeX), `mermaid-cli` (diagramas)

| Distribución | Comando |
|---|---|
| Arch / Omarchy | `sudo pacman -S imagemagick libheif ghostscript` |
| Fedora | `sudo dnf install ImageMagick libheif ghostscript` |
| Ubuntu / Debian | `sudo apt install imagemagick libheif1 ghostscript` |

### Uso

- Abrir un `.png / .jpg / .gif / .webp / .avif ...` (por ejemplo desde Neo-tree) lo muestra como imagen.
- En Markdown, `![alt](ruta/imagen.png)` se dibuja debajo de la línea.
- `<leader>ui` → imagen bajo el cursor en ventana flotante.
- Diagnóstico: `:checkhealth snacks` (sección **image**).


## 4. Imágenes dentro de tmux

tmux tiene que dejar pasar las secuencias gráficas hacia Ghostty. En `~/.config/tmux/tmux.conf`:

```bash
# --- Imágenes en Neovim dentro de tmux (Ghostty / kitty) ---
# Deja pasar el protocolo gráfico de kitty hacia la terminal.
set -g allow-passthrough on
# Evita que tmux muestre avisos que tapan/borran las imágenes.
set -g visual-activity off
# Pasa a Neovim qué terminal hay fuera de tmux (para detectar Ghostty).
set -ga update-environment " TERM TERM_PROGRAM"
```

Recargar: `prefijo + q`, o cerrar tmux por completo (`tmux kill-server`) y volver a abrirlo **desde Ghostty**.

La configuración completa de tmux está en [`tmux.md`](tmux.md).


## 5. Problemas comunes

| Síntoma | Solución |
|---|---|
| `terminal does not support the kitty graphics protocol` | No estás en Ghostty/kitty: abre nvim desde una de ellas |
| Funciona fuera de tmux pero no dentro | Recarga tmux o `tmux kill-server` y ábrelo desde Ghostty |
| No se ven imágenes en Markdown | Revisa `:checkhealth snacks` (necesita el parser treesitter de markdown) |
| `.avif` en blanco o `no decode delegate for this image format` | Instala `libheif` y comprueba con `magick identify imagen.avif` |
| Formatos raros (svg, pdf, heic...) no salen | Instala ImageMagick / ghostscript |
