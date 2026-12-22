local data_dir = os.getenv("XDG_DATA_HOME")
if not data_dir then
	data_dir = os.getenv("HOME")
	if not data_dir then
		data_dir = "~/.local/share"
	end
	data_dir = data_dir .. "/.local/share"
end

data_dir = data_dir .. "/hypr"

return {
	---@param items table
	---@param predicate function
	---@return integer index -- index of the item if matches, otherwise 0
	contains = function(items, expected_item)
		for i, item in pairs(items) do
			if item == expected_item then
				return i
			end
		end
		return 0
	end,

	---@param num number
	round = function(num)
		return num >= 0 and math.floor(num + 0.5) or math.ceil(num - 0.5)
	end,

	data_dir = data_dir,

	---@return boolean success
	ensure_data_dir = function()
		local exists = os.rename(data_dir, data_dir)
		if exists then
			return true
		end

		if os.execute("mkdir " .. data_dir) then
			return true
		end

		return false
	end,

	notify = function() end,
}
