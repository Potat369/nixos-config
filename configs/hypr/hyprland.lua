-- require("monitors")
require("apps")
require("binds")
require("window_rules")
require("languages")

local languages = { "us", "fi", "ru", "ua" }

hl.config({
	general = {
		gaps_in = 2,
		gaps_out = 4,
		border_size = 0,
		resize_on_border = false,
		allow_tearing = true,
		layout = "dwindle",
	},
	decoration = {
		rounding = 4,
		blur = { enabled = false },
		shadow = { enabled = false },
	},
	animations = {
		enabled = false,
	},
	dwindle = {
		preserve_split = true,
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		disable_watchdog_warning = true,
		font_family = "DejaVuSansM Nerd Font",
		enable_anr_dialog = false,
		background_color = "0x000",
	},
	render = {
		direct_scanout = false,
	},
	xwayland = {
		force_zero_scaling = true,
	},
	input = {
		kb_layout = table.concat(languages, ", "),
		follow_mouse = 1,
		sensitivity = -0.5,
		touchpad = {
			natural_scroll = true,
			disable_while_typing = false,
		},
	},
	debug = {
		full_cm_proto = true,
	},
})

hl.env("XCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_SIZE", "20")

for i, _ in ipairs(languages) do
	hl.bind("SUPER + F" .. i, hl.dsp.exec_cmd("hyprctl switchxkblayout all " .. i - 1))
end
