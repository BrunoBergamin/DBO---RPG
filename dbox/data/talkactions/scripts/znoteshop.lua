function onSay(player, words, param)
	local storage = 54073
	local cooldown = 15

	if player:getStorageValue(storage) > os.time() then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Can only be executed once every " .. cooldown .. " seconds. Remaining cooldown: " .. player:getStorageValue(storage) - os.time())
		return false
	end

	player:setStorageValue(storage, os.time() + cooldown)

	local typeDesc = {
		"itemids",
		"pending premium (skip)",
		"pending gender change (skip)",
		"pending character name change (skip)",
		"Outfit and addons",
		"Mounts",
		"Instant house purchase",
		"Donate vocation"
	}

	local vocationNames = {
		[10] = "Goku Reborn",
		[30] = "Vegeta Reborn",
		[50] = "Piccolo Reborn",
		[70] = "Android 17 Reborn",
		[90] = "Android 18 Reborn",
		[110] = "Janemba Reborn",
		[130] = "Freeza Reborn",
		[150] = "Cooler Reborn",
		[170] = "Cell Reborn",
		[190] = "Gohan Reborn",
		[210] = "Trunks Reborn",
		[230] = "Majin Boo Reborn",
		[250] = "Dende Reborn",
		[270] = "Broly Reborn",
		[290] = "Uub Reborn",
		[310] = "Tsuful Reborn",
		[330] = "Bardock Reborn",
		[350] = "Kuririn Reborn",
		[370] = "Pan Reborn",
		[390] = "Shenron Reborn",
		[410] = "Kame Reborn",
		[430] = "Vegetto Reborn",
		[450] = "Zaiko Reborn",
		[470] = "King Reborn"
	}

	local orderQuery = db.storeQuery("SELECT `id`, `type`, `itemid`, `count` FROM `znote_shop_orders` WHERE `account_id` = " .. player:getAccountId() .. ";")
	local served = false

	if orderQuery == false then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You have no orders.")
		return false
	end

	repeat
		local orderId = result.getNumber(orderQuery, "id")
		local orderType = result.getNumber(orderQuery, "type")
		local itemId = result.getNumber(orderQuery, "itemid")
		local count = result.getNumber(orderQuery, "count")

		print("Processing type " .. orderType .. ": " .. (typeDesc[orderType] or "Unknown or custom type"))

		if orderType == 1 then
			served = true
			if player:getFreeCapacity() >= ItemType(itemId):getWeight(count) then
				db.query("DELETE FROM `znote_shop_orders` WHERE `id` = " .. orderId .. ";")
				player:addItem(itemId, count)
				player:sendTextMessage(MESSAGE_INFO_DESCR, "Congratulations! You have received " .. count .. " x " .. ItemType(itemId):getName() .. "!")
			else
				player:sendTextMessage(MESSAGE_STATUS_WARNING, "Need more CAP!")
			end
		elseif orderType == 5 then
			served = true
			local outfits = {}
			if itemId > 1000 then
				local first = math.floor(itemId / 1000)
				table.insert(outfits, first)
				itemId = itemId - (first * 1000)
			end
			table.insert(outfits, itemId)

			for _, outfitId in pairs(outfits) do
				if not player:hasOutfit(outfitId, count) then
					db.query("DELETE FROM `znote_shop_orders` WHERE `id` = " .. orderId .. ";")
					player:addOutfit(outfitId)
					player:addOutfitAddon(outfitId, count)
					player:sendTextMessage(MESSAGE_INFO_DESCR, "Congratulations! You have received a new outfit!")
				else
					player:sendTextMessage(MESSAGE_STATUS_WARNING, "You already have this outfit and addon!")
				end
			end
		elseif orderType == 6 then
			served = true
			if not player:hasMount(itemId) then
				db.query("DELETE FROM `znote_shop_orders` WHERE `id` = " .. orderId .. ";")
				player:addMount(itemId)
				player:sendTextMessage(MESSAGE_INFO_DESCR, "Congratulations! You have received a new mount!")
			else
				player:sendTextMessage(MESSAGE_STATUS_WARNING, "You already have this mount!")
			end
		elseif orderType == 7 then
			served = true
			local house = House(itemId)
			local buyerQuery = db.storeQuery("SELECT `name` FROM `players` WHERE `id` = " .. count .. " LIMIT 1")
			if buyerQuery ~= false then
				local buyerName = result.getString(buyerQuery, "name")
				result.free(buyerQuery)
				if house then
					db.query("DELETE FROM `znote_shop_orders` WHERE `id` = " .. orderId .. ";")
					house:setOwnerGuid(count)
					player:sendTextMessage(MESSAGE_INFO_DESCR, "You have successfully bought the house " .. house:getName() .. " on " .. buyerName .. ".")
				end
			end
		elseif orderType == 8 then
			served = true
			local vocation = Vocation(itemId)
			if not vocation then
				player:sendTextMessage(MESSAGE_STATUS_WARNING, "This donate vocation is not configured correctly.")
			elseif player:getVocation():getId() == itemId then
				player:sendTextMessage(MESSAGE_STATUS_WARNING, "This character already uses the vocation " .. (vocationNames[itemId] or itemId) .. ".")
			else
				db.query("DELETE FROM `znote_shop_orders` WHERE `id` = " .. orderId .. ";")
				player:setVocation(vocation)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:sendTextMessage(MESSAGE_INFO_DESCR, "Congratulations! Your character is now using the vocation " .. (vocationNames[itemId] or itemId) .. ".")
			end
		end
	until not result.next(orderQuery)

	result.free(orderQuery)
	if not served then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "You have no orders to process in-game.")
	end
	return false
end