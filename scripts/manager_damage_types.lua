--
-- Campaign damage types for Old School Essentials.
-- The ruleset list lives in DataCommon.dmgtypes. ActionCore.setDamageTypes
-- replaces that list and rebuilds the effect descriptor group. addBasicDamageType
-- makes a campaign type behave like fire or piercing on a single-type hit.
-- There is no remove function for the basic-type cache, so a deleted type leaves
-- the session until reload. setDamageTypes drops it from isDamageType immediately,
-- which is what attacks and Dmg Res / Vuln / Immune consult.
--

local tBuiltin = nil;
local tBuiltinSet = {};
local tBasicAdded = {};

function clean(s)
	s = StringManager.trim(s or ""):lower();
	s = s:gsub("[^a-z0-9 %-]", "");
	s = s:gsub("%s+", " ");
	s = s:gsub("%-+", "-");
	s = StringManager.trim(s);
	s = s:gsub("^-+", ""):gsub("-+$", "");
	return StringManager.trim(s);
end

function capture()
	if tBuiltin then
		return;
	end

	tBuiltin = {};
	tBuiltinSet = {};
	for _, sType in ipairs(ActionCore.getDamageTypes() or {}) do
		local sClean = clean(sType);
		if sClean ~= "" and not tBuiltinSet[sClean] then
			tBuiltinSet[sClean] = true;
			table.insert(tBuiltin, sClean);
		end
	end
end

function getBuiltin()
	capture();
	return tBuiltin;
end

function isBuiltin(sType)
	capture();
	return tBuiltinSet[sType] == true;
end

function getCustom()
	local tCustom = {};
	local tSeen = {};
	for _, node in ipairs(DB.getChildList("damagetypes.list")) do
		local sType = clean(DB.getValue(node, "name", ""));
		if sType ~= "" and not tBuiltinSet[sType] and not tSeen[sType] then
			tSeen[sType] = true;
			table.insert(tCustom, sType);
		end
	end
	table.sort(tCustom);
	return tCustom;
end

function apply()
	capture();

	local tAll = {};
	for _, sType in ipairs(tBuiltin) do
		table.insert(tAll, sType);
	end

	for _, sType in ipairs(getCustom()) do
		table.insert(tAll, sType);
		if not tBasicAdded[sType] then
			ActionCore.addBasicDamageType(sType);
			if DiceRollManager and DiceRollManager.registerDamageTypeKey then
				DiceRollManager.registerDamageTypeKey(sType);
			end
			tBasicAdded[sType] = true;
		end
	end

	ActionCore.setDamageTypes(tAll);
end

function onInit()
	capture();
	DesktopManager.registerSidebarToolButton({
		sIcon = "sidebar_icon_recordtype_power",
		tooltipres = "sidebar_tooltip_damagetypes",
		class = "damagetypes",
		path = "damagetypes",
	});
end

function onTabletopInit()
	if Session.IsHost then
		local nodeRoot = DB.createNode("damagetypes");
		DB.setPublic(nodeRoot, true);
		local nodeList = DB.createNode("damagetypes.list");
		DB.setPublic(nodeList, true);
	end

	DB.addHandler("damagetypes.list", "onChildAdded", apply);
	DB.addHandler("damagetypes.list", "onChildDeleted", apply);
	DB.addHandler("damagetypes.list.*.name", "onUpdate", apply);
	apply();
end
