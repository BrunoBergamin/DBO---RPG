local storage = 88767

function onSay(player, words, param)
	if player:getStorageValue(storage) == 1 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Did you already get this code!")
	else
		player:addItem(2160, 2)
		player:setStorageValue(storage, 1)
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "you just redeem the welcome code!")
	end
	return false
end