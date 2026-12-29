require('easy-dotnet').setup({
	picker = 'telescope',
	-- Let filetype detection attach Roslyn so project XML stays with ProjX.
	lsp = { preload_roslyn = false },
})
