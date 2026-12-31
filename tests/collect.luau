local collectParts = require("../src/Core/CollectParts")

local function instance(isPart, anchored, descendants)
	return {
		Anchored = anchored,
		IsA = function(_, className)
			assert(className == "BasePart")
			return isPart
		end,
		GetDescendants = function()
			return descendants or {}
		end,
	}
end

local loose = instance(true, false)
local fixed = instance(true, true)
local model = instance(false, nil, { fixed, loose, instance(false) })
local function unanchored(part)
	return not part.Anchored
end

assert(#collectParts({}, unanchored) == 0)
assert(#collectParts({ fixed }, unanchored) == 0)
assert(collectParts({ loose }, unanchored)[1] == loose)
local results = collectParts({ model, loose }, unanchored)
assert(#results == 1 and results[1] == loose)
print("Selection checks passed")
