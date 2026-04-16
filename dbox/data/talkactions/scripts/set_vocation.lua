function onSay(player, words, param)
	if not player:getGroup():getAccess() then
		return true
	end

	if player:getAccountType() < ACCOUNT_TYPE_GOD then
		return false
	end

	local split = param:splitTrimmed(",")
	if not split[1] then
		player:sendCancelMessage("Insufficient parameters, usage: /setvoc vocationId or /setvoc playerName, vocationId")
		return false
	end

	local target = player
	local vocationId = tonumber(split[1])
	if split[2] then
		target = Player(split[1])
		if not target then
			player:sendCancelMessage("A player with that name is not online.")
			return false
		end

		vocationId = tonumber(split[2])
	end

	if not vocationId then
		player:sendCancelMessage("Invalid vocation id.")
		return false
	end

	local vocation = Vocation(vocationId)
	if not vocation then
		player:sendCancelMessage("Vocation not found.")
		return false
	end

	target:setVocation(vocation)
	target:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format("%s agora usa a vocation %d.", target:getName(), vocationId))
	if target ~= player then
		target:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format("Sua vocation foi alterada para %d por %s.", vocationId, player:getName()))
	end
	return false
end