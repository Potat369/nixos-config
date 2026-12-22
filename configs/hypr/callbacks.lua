local i = 0
local callbacks = {}

---@param callback function
---@return integer
local function add_callback(callback)
	i = i + 1
	callbacks[i] = callback
	return i
end

---@param index integer
---@return function?
local function get_callback(index)
	local callback = callbacks[index]
	callbacks[index] = nil
	return callback
end

return {
	add_callback = add_callback,
	get_callback = get_callback,
}
