-- Planned modes:
--
-- Show external only (default)
-- Show internal only
-- Mirror internal
-- Extend
--
-- Planned behavior:
--
-- B: Monitors by default are on 'highres' mode, and can be switched using bind.
--    This mode persists in-between config reloads but not between restart
-- B: There is master monitor in situations where i want to use my laptop's display
--    as a main monitor
--
-- Questions:
--
-- Q: Should modes be saved in-between restarts?
-- A: Yes
-- Q: Considering that i want everything in one button press (less visual selection),
--    how should i implement action that can be triggered for both monitors separately?
-- A: Action is applied to monitor where cursor is currently at
--
-- Binds:
--
-- SUPER + A -> Super key (submap)
--
-- U -> Switch between 'highres' and 'highrr' on external display
-- I -> Change resolution through dmenu
-- J -> External only mode    0
-- K -> Mirror mode           1
-- L -> Extend mode           2
-- M -> Switch main-monitor
-- S -> Sleep (Turn off displays for power-saving)

local apps = require("apps")
local utils = require("utils")

---@enum Mode
local modes = {
	external_only = 0,
	mirror = 1,
	extend = 2,
}

---@type Mode
local mode

local internal = "eDP-1"
local internal_mode = "preferred"

local external = "HDMI-A-2"
local external_active = false
local external_mode = "highres"

local main_monitor = "HDMI-A-2"

local function mirror_internal()
	hl.monitor({
		output = internal,
		disabled = false,
	})
	hl.monitor({
		output = external,
		mirror = internal,
		disabled = false,
	})
end

local function show_external()
	hl.monitor({
		output = external,
		mode = external_mode,
		disabled = false,
	})
	hl.monitor({
		output = internal,
		mode = internal_mode,
		disabled = true,
	})
end

local function discover_monitors()
	for _, m in ipairs(hl.get_monitors()) do
		if m.name == external then
			external_active = true
		end
	end
end

local function change_resolution_callback(res)
	hl.notification.create({ text = res, timeout = 3000 })
end

local resolution_format = "%sx%s@%s"
local function change_resolution()
    -- stylua: ignore
	if not utils.ensure_data_dir() then return nil end

	local monitor = hl.get_active_monitor()
	if monitor then
		if type(monitor.available_modes) ~= "table" then
			return
		end
		local modes = {}
		local current_mode =
			string.format(resolution_format, monitor.width, monitor.height, utils.round(monitor.refresh_rate))
		local selected_index = 0
		for i, m in ipairs(monitor.available_modes) do
			local mode = string.format(resolution_format, m.width, m.height, utils.round(m.refresh_rate))
			table.insert(modes, mode)
			if mode == current_mode then
				selected_index = i
			end
		end

		hl.exec_cmd(apps.dmenu(modes, change_resolution_callback, selected_index))
	end
end

local function change_resolution_priority()
    -- stylua: ignore
	if not external_active then return end
	if external_mode == "highres" then
		external_mode = "highrr"
	else
		external_mode = "highres"
	end
	hl.monitor({ output = external, mode = external_mode })
end

local function apply_mode()
	if mode == modes.external_only then
		show_external()
	elseif mode == modes.mirror then
		mirror_internal()
	elseif mode == modes.extend then
	end
end

local function save_mode()
	utils.ensure_data_dir()

	local file = io.open(utils.data_dir .. "/monitor_mode", "w+")
	if file then
		file:write(tostring(mode))
		file:flush()
	end
end

---@param _mode Mode
local function change_mode(_mode)
	mode = _mode
	save_mode()

    -- stylua: ignore
    if not external_active then return end

	apply_mode()
end

local function assemble_state()
	discover_monitors()

	local mode_file = io.open(utils.data_dir .. "/monitor_mode", "rb")

	if mode_file then
		local read_mode = mode_file:read("n")
		if 0 <= read_mode and read_mode <= 2 then
			change_mode(read_mode)
			return
		end
	end

	change_mode(modes.external_only)
end

hl.on("hyprland.start", assemble_state)
hl.on("config.reloaded", function()
	local file = io.open(utils.data_dir .. "/external_res", "r")
	if file then
	end
	assemble_state()
end)
hl.on("config.unload", function()
	utils.ensure_data_dir()

	local file = io.open(utils.data_dir .. "/external_res", "w+")
	if file then
		local n = 0
		if external_mode == "highrr" then
			n = 1
		end
		file:write(tostring(1))
		file:flush()
	end
end)

hl.on("monitor.added", function(m)
	if m.name == external then
		external_active = true
		apply_mode()
	end
end)

hl.on("monitor.removed", function(m)
	hl.notification.create({ text = m.name, timeout = 20000 })
	if m.name == external then
		external_active = false
		hl.monitor({
			output = internal,
			mode = internal_mode,
			disabled = false,
		})
	end
end)

return {
	change_mode = change_mode,
	change_resolution = change_resolution,
	change_resolution_priority = change_resolution_priority,
}
