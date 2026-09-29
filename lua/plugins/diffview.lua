-- Only use red/green backgrounds in diffs: changed lines show as removed
-- (red) on the old side and added (green) on the new side, instead of blue.
local side_hl = {
	a = { DiffChange = 'DiffDelete', DiffText = 'DiffDelete' },
	b = { DiffChange = 'DiffAdd', DiffText = 'DiffAdd' },
}

local function apply_side_hl(winid, overrides)
	local entries = {}
	for entry in vim.wo[winid].winhighlight:gmatch('[^,]+') do
		local from = entry:match('^([^:]+):')
		if not overrides[from] then table.insert(entries, entry) end
	end
	for from, to in pairs(overrides) do
		table.insert(entries, from .. ':' .. to)
	end

	vim.wo[winid].winhighlight = table.concat(entries, ',')
end

require('diffview').setup {}

vim.api.nvim_create_autocmd('User', {
	group = vim.api.nvim_create_augroup('diffview-side-hl', { clear = true }),
	pattern = 'DiffviewDiffBufWinEnter',
	callback = function()
		local view = require('diffview.lib').get_current_view()
		local layout = view and view.cur_layout
		if not layout then return end

		for symbol, overrides in pairs(side_hl) do
			local win = layout[symbol]
			if win and win.id and vim.api.nvim_win_is_valid(win.id) then
				apply_side_hl(win.id, overrides)
			end
		end
	end,
})
