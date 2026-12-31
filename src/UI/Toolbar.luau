return function(studioPlugin)
	local toolbar = studioPlugin:CreateToolbar("OpenBlox")
	local actions = {}

	function actions:add(id, label, tooltip, run)
		local button = toolbar:CreateButton(id, tooltip, "", label)
		button.Click:Connect(function()
			button:SetActive(false)
			run()
		end)
	end

	return actions
end
