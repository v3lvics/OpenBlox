local Selection = game:GetService("Selection")
local createToolbar = require(script.UI.Toolbar)
local findUnanchored = require(script.Modules.FindUnanchored)

local toolbar = createToolbar(plugin)
toolbar:add("OpenBloxFindUnanchored", "Find Unanchored", "Select unanchored parts inside the current selection", function()
	local roots = Selection:Get()
	if #roots == 0 then
		warn("[OpenBlox] Select parts, models, or folders in Explorer first.")
		return
	end

	local matches = findUnanchored(roots)
	if #matches > 0 then
		Selection:Set(matches)
	end
	print(("[OpenBlox] Unanchored parts found: %d"):format(#matches))
end)
