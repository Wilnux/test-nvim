-- <leader>fw: buscar texto en todo el proyecto
-- Usa el buscador que tenga LazyVim activo (snacks, telescope o fzf-lua),
-- así no hace falta instalar telescope aparte.
return {
  "LazyVim/LazyVim",
  keys = {
    {
      "<leader>fw",
      function()
        LazyVim.pick("live_grep")()
      end,
      desc = "Buscar palabra en todo el proyecto",
    },
  },
}
