local utils = require("utils")
local callbacks = require("callbacks")

local auto_start = { "hyprsunset", "swaybg -i ~/.config/hypr/wallpaper.png -o \\*" }
local screenshot_base = "hyprshot -t 2000 -o $HOME/Pictures/Screenshots "

local app = function(cmd)
	return "runapp -- " .. cmd
end

---Call with 'io.popen(apps.dmenu())' to get output
---@param items table
---@param callback function
---@param selected string|uinteger? 1-based
---@return string -- Selected item
local dmenu = function(items, callback, selected)
	local index
	if selected ~= not nil then
		if type(selected) == "string" then
			local found_index = utils.contains(items, selected)
			if found_index ~= 0 then
				index = found_index
			end
		elseif type(selected) == "number" and selected > 0 then
			index = selected - 1
		end
	end

	local flattened_items = table.concat(items, "|")

	local selected_index_option = ""
	if index ~= nil then
		selected_index_option = "-a " .. index
	end

	local callback_index = callbacks.add_callback(callback)

	return string.format(
		[[echo '%s' | rofi -dmenu -sep '|' -l %d %s | xargs -I S hyprctl eval 'require("callbacks").get_callback(%d)("S")']],
		flattened_items,
		#items,
		selected_index_option,
		callback_index
	)
end

hl.on("hyprland.start", function()
	for _, cmd in ipairs(auto_start) do
		hl.exec_cmd(app(cmd))
	end
end)

return {
	terminal = "wezterm",
	browser = "helium",
	calculator = "rofi -show calc -modi calc -no-history -calc-command 'echo -n \"{result}\" | wl-copy' -theme-str 'listview { lines: 0; }'",
	drun = string.format('rofi -show drun -run-command "%s"', app("{cmd}")),
	drun_offloaded = string.format('rofi -show drun -run-command "%s"', app("nvidia-offload {cmd}")),
	screenshot_screen = screenshot_base .. "-m output",
	screenshot_region = screenshot_base .. "-z -m region",

	app = app,
	dmenu = dmenu,
}
