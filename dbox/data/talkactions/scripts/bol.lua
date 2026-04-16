local itemBol = 13005
local storage = 75001
local valor = 5000
local time = 1.5


function onSay(player, words, param)
	if player:getExhaustion(storage) <= 0 then
		player:setExhaustion(storage, time)

		if player:getMoney() >= valor then
			player:addItem(itemBol, 1)
			player:removeMoney(valor)
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "you bought it bol.")
		else
			player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You don't have 50 dollars to buy !bol.")
		end
	else
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You are exausted.")
	end
	return false
end
