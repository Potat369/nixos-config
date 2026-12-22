local apps = require("apps")
local monitors = require("monitors")

local e = hl.dsp.exec_cmd
local b = hl.bind
local w = hl.dsp.window

b("SUPER + R", e(apps.drun))
b("SUPER + G", e(apps.drun_offloaded))
b("SUPER + E", e(apps.app(apps.calculator)))
b("SUPER + Q", e(apps.app(apps.terminal)))
b("SUPER + B", e(apps.app(apps.browser)))

b("SUPER + PERIOD", e(apps.screenshot_region))
b("SUPER + SLASH", e(apps.screenshot_screen))

b("SUPER + C", w.close())
b("SUPER + V", w.float({ action = "toggle" }))

b("SUPER + M", e("systemctl poweroff"))
b("SUPER + N", e("systemctl reboot"))

b("SUPER + Z", hl.dsp.pass({ window = "class:^(com\\.obsproject\\.Studio)$" }))

b("SUPER + SHIFT + right", w.resize({ x = 40, y = 0, relative = true }), { repeating = true })
b("SUPER + SHIFT + left", w.resize({ x = -40, y = 0, relative = true }), { repeating = true })
b("SUPER + SHIFT + up", w.resize({ x = 0, y = -40, relative = true }), { repeating = true })
b("SUPER + SHIFT + down", w.resize({ x = 0, y = 40, relative = true }), { repeating = true })

b("SUPER + left", hl.dsp.focus({ direction = "l" }))
b("SUPER + right", hl.dsp.focus({ direction = "r" }))
b("SUPER + up", hl.dsp.focus({ direction = "u" }))
b("SUPER + down", hl.dsp.focus({ direction = "d" }))

b("SUPER + CTRL + left", w.move({ direction = "l" }))
b("SUPER + CTRL + right", w.move({ direction = "r" }))
b("SUPER + CTRL + up", w.move({ direction = "u" }))
b("SUPER + CTRL + down", w.move({ direction = "d" }))

for i = 1, 10 do
	b("SUPER + " .. i % 10, hl.dsp.focus({ workspace = i }))
	b("SUPER + SHIFT + " .. i % 10, w.move({ workspace = i }))
end

b("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
b("SUPER + SHIFT + S", w.move({ workspace = "special:magic" }))

b("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
b("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

b("SUPER + mouse:272", w.drag(), { mouse = true })
b("SUPER + mouse:273", w.resize(), { mouse = true })

b("XF86AudioRaiseVolume", e("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
b("XF86AudioLowerVolume", e("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
b("XF86AudioMute", e("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { repeating = true, locked = true })
b("XF86AudioMicMute", e("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { repeating = true, locked = true })
b("XF86MonBrightnessUp", e("brightnessctl s 10%+"), { repeating = true, locked = true })
b("XF86MonBrightnessDown", e("brightnessctl s 10%-"), { repeating = true, locked = true })

b("XF86AudioNext", e("playerctl next"), { locked = true })
b("XF86AudioPause", e("playerctl play-pause"), { locked = true })
b("XF86AudioPlay", e("playerctl play-pause"), { locked = true })
b("XF86AudioPrev", e("playerctl previous"), { locked = true })

b("SUPER + A", hl.dsp.submap("monitor_management"))
hl.define_submap("monitor_management", "reset", function()
	b("I", monitors.change_resolution)
	b("U", monitors.change_resolution_priority)
	b("J", function()
		monitors.change_mode(0)
	end)
	b("K", function()
		monitors.change_mode(1)
	end)
	b("L", function()
		monitors.change_mode(2)
	end)
	b("catchall", hl.dsp.submap("reset"))
end)
