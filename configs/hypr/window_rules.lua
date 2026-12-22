hl.window_rule({ match = { class = "Aseprite" }, tile = true })
hl.window_rule({ match = { class = "Minecraft.*" }, tile = true })
hl.window_rule({ match = { class = "Cleanroom" }, tile = true })

hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

hl.window_rule({
	match = {
		class = "^$",
		title = "^$",
		xwayland = 1,
		float = 1,
		fullscreen = 0,
		pin = 0,
	},
	no_initial_focus = true,
})
