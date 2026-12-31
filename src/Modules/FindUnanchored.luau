local collectParts = require(script.Parent.Parent.Core.CollectParts)

return function(roots)
	return collectParts(roots, function(part)
		return not part.Anchored
	end)
end
