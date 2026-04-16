local firstItems = {
	2650,
	2662,
	2641,
	12951,
	12952,
	13005,
	12987,
	2160,
	3983
}

function onLogin(player)
	if player:getLastLoginSaved() == 0 then
		player:addItem(1988, 1):addItem(12953, 1)
		for i = 1, #firstItems do
			player:addItem(firstItems[i], 1)
		end
	end
	return true
end
