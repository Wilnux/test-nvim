-- Carga el tema actual de Omarchy sin rutas fijas de usuario.
-- Busca primero la ubicación nueva (~/.local/state) y luego la antigua (~/.config).
local candidates = {
	vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua"),
	vim.fn.expand("~/.config/omarchy/current/theme/neovim.lua"),
}

for _, path in ipairs(candidates) do
	if vim.uv.fs_stat(path) then
		local ok, spec = pcall(dofile, path)
		if ok and type(spec) == "table" then
			return spec
		end
	end
end

return {}
