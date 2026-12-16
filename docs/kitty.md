# kitty (imágenes en Neovim + tmux)

**kitty** es la terminal que creó el protocolo gráfico que usa Neovim para mostrar imágenes (`snacks.image`), así que funciona sin configuración extra. Sirve en cualquier distribución Linux.


## 1. Instalar kitty

| Distribución | Comando |
|---|---|
| Arch / Omarchy | `sudo pacman -S kitty` |
| Fedora | `sudo dnf install kitty` |
| Ubuntu / Debian | `sudo apt install kitty` |

Dependencias para imágenes (las mismas que en Ghostty):

| Distribución | Comando |
|---|---|
| Arch / Omarchy | `sudo pacman -S imagemagick libheif ghostscript` |
| Fedora | `sudo dnf install ImageMagick libheif ghostscript` |
| Ubuntu / Debian | `sudo apt install imagemagick libheif1 ghostscript` |

### Comprobar que estás en kitty

```bash
echo $TERM    # debe salir: xterm-kitty
```


## 2. Configuración de kitty

### Ruta: `~/.config/kitty/kitty.conf`

El repositorio trae un `kitty/kitty.conf` base. Para usarlo:

```bash
mkdir -p ~/.config/kitty
cp kitty/kitty.conf ~/.config/kitty/kitty.conf
```

Contenido:

```ini
# Fondo semitransparente (la config de nvim deja el fondo transparente)
background_opacity 0.9
```

Recargar sin cerrar kitty: `Ctrl + Shift + F5`.


## 3. Imágenes en Neovim

No hay que hacer nada más: `nvim/lua/plugins/image.lua` activa `snacks.image`.

- Abrir un `.png / .jpg / .gif / .webp / .avif` lo muestra como imagen.
- En Markdown, `![alt](ruta/imagen.png)` se dibuja debajo de la línea.
- `<leader>ui` → imagen bajo el cursor en ventana flotante.
- Diagnóstico: `:checkhealth snacks` (sección **image**).


## 4. Dentro de tmux

Igual que con Ghostty, tmux debe dejar pasar las imágenes (`~/.config/tmux/tmux.conf`):

```bash
set -g allow-passthrough on
set -g visual-activity off
set -ga update-environment " TERM TERM_PROGRAM"
```

Más detalles en [`ghostty.md`](ghostty.md#4-imágenes-dentro-de-tmux) y [`tmux.md`](tmux.md).
