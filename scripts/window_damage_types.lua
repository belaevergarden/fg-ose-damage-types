function onInit()
	local tShow = {};
	for _, sType in ipairs(OSEDamageTypes.getBuiltin()) do
		table.insert(tShow, sType);
	end
	table.sort(tShow);

	for _, sType in ipairs(tShow) do
		local wType = list_builtin.createWindow();
		if wType and wType.name then
			wType.name.setValue(sType);
		end
	end

	if not Session.IsHost then
		list.setReadOnly(true);
		if list_iadd then
			list_iadd.setVisible(false);
		end
		if list_iedit then
			list_iedit.setVisible(false);
		end
	end
end
