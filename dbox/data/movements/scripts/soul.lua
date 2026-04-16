function onStepIn(player, item, position, fromPosition)
	if not player then return false end
	if player:getMana() >= 1000 then
		if item:getId() == 12666 then
			if player:getSoul() < 100 then
				player:addSoul(1)
				player:addMana(-1000)
				local position = player:getPosition()
				position:sendMagicEffect(2)
			end
		end
	end
	return true
end