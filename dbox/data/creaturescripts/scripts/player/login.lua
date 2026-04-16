function onLogin(player)
	local playerId = player:getGuid()
	local serverName = configManager.getString(configKeys.SERVER_NAME)
	local loginStr = "Welcome to " .. serverName .. "!"
	if player:getLastLoginSaved() <= 0 then
		loginStr = loginStr .. " Please choose your outfit."
		player:sendOutfitWindow()
	else
		if loginStr ~= "" then
			player:sendTextMessage(MESSAGE_STATUS_DEFAULT, loginStr)
		end

		loginStr = string.format("Your last visit in %s: %s.", serverName, os.date("%d %b %Y %X", player:getLastLoginSaved()))
	end
	player:sendTextMessage(MESSAGE_STATUS_DEFAULT, loginStr)
	

	local doublexp = player:getStorageValue(75003)
    if doublexp > os.time() then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "[Potion System] You have an XP bonus activated!")
	else
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "[Potion System] You not have an active XP bonus.")
    end

	if player:getPremiumDays() > 0 then
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "[Premium System] By being a VIP you have 20% more XP.")
    end

	--Shaders
	--[[local resultId = db.storeQuery("SELECT shader_id FROM players WHERE id = " .. playerId)
	if resultId ~= false then
		local shaderId = result.getDataInt(resultId, "shader_id")
		result.free(resultId)

		local outfit = player:getOutfit()
		outfit.lookShader = shaderId or outfit.lookShader -- verificação lookShader
		player:setOutfit(outfit)
	end]]



	-- ESPECIAIS
	local storageImortal = 40009
	if player:getStorageValue(storageImortal) == 1 then
		player:setStorageValue(storageImortal, 0)
	end

	local storageLife = 40008
	if player:getStorageValue(storageLife) == 1 then
		player:setStorageValue(storageLife, 0)
	end
	-- ESPECIAIS FIM






	
	-- Events
	player:registerEvent("PlayerDeath")
	player:registerEvent("DropLoot")
	player:registerEvent("OutfitPlayer")
	player:registerEvent("QuestLog")
	player:registerEvent("Shop")
	player:registerEvent("TpMonster")
	player:registerEvent("Balanced")
	player:registerEvent("RecompensaLevelUp")


	--DungeonSystem
	player:registerEvent("Dungeonlvl50")


	--Especiais
	player:registerEvent("SheronSpecial")
	player:registerEvent("BrolySpecial")
	return true
end
