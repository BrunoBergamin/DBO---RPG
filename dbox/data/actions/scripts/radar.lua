local config = {
	storage = 32432,
	version = 1,
	marks = {
		{mark = 3, pos = Position(1350, 545, 7), desc = "1 Star Sphere"},
		{mark = 3, pos = Position(1500, 648, 7), desc = "2 Star Sphere"},
		{mark = 3, pos = Position(1280, 736, 6), desc = "3 Star Sphere"},
		{mark = 3, pos = Position(1484, 554, 7), desc = "4 Star Sphere"},
		{mark = 3, pos = Position(422, 952, 7), desc = "5 Star Sphere"},
		{mark = 3, pos = Position(552, 985, 7), desc = "6 Star Sphere"},
		{mark = 3, pos = Position(377, 858, 7), desc = "7 Star Sphere"},
	}
}

function onUse(player, item, fromPosition, target, toPosition, isHotkey)
	for _, m in pairs(config.marks) do
		doAddMapMark(player, m.pos, m.mark, m.desc ~= nil and m.desc or "")
	end
	player:sendTextMessage(MESSAGE_INFO_DESCR, "Now you have the locations of the spheres on your mini map.")
	player:setStorageValue(config.storage, config.version)
	return true
end
