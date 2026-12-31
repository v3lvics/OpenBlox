-- Explorer can include both a model and one of its children.
return function(roots, matches)
	local parts = {}
	local seen = {}

	local function visit(instance)
		if instance:IsA("BasePart") and not seen[instance] then
			seen[instance] = true
			if matches(instance) then
				table.insert(parts, instance)
			end
		end
	end

	for _, root in roots do
		visit(root)
		for _, descendant in root:GetDescendants() do
			visit(descendant)
		end
	end
	return parts
end
