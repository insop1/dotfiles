---@diagnostic disable: undefined-global

require("full-border"):setup {
	-- Available values: ui.Border.PLAIN, ui.Border.ROUNDED
	set = ui.Border.ROUNDED,
}

require("git"):setup {
	-- Order of status signs showing in the linemode
	order = 1500,
}

require("recycle-bin"):setup()
