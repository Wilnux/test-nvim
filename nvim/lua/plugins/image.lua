-- 📦 Imágenes dentro de Neovim con snacks.image (incluido en LazyVim)
-- No necesita luarocks ni `magick` de Lua: funciona en cualquier Linux.
--
-- Requisitos:
--   • Terminal con el protocolo gráfico de kitty: kitty, Ghostty o WezTerm
--     (foot, alacritty y gnome-terminal NO lo soportan)
--   • ImageMagick para convertir formatos (y libheif para .avif)
--   • Dentro de tmux: `set -g allow-passthrough on` (ver docs/tmux.md)
--
-- Diagnóstico: :checkhealth snacks  (sección "image")
-- Guías: docs/kitty.md, docs/ghostty.md y docs/tmux.md del repositorio
return {
  "folke/snacks.nvim",
  opts = {
    image = {
      enabled = true,
      doc = {
        enabled = true,
        inline = true, -- dibuja la imagen dentro del buffer
        float = true, -- si no se puede inline, usa ventana flotante
        max_width = 100,
        max_height = 40,
      },
    },
  },
  keys = {
    {
      "<leader>ui",
      function()
        Snacks.image.hover()
      end,
      desc = "Ver imagen bajo el cursor",
    },
  },
}
