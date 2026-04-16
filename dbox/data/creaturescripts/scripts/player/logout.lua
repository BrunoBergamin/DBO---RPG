function onLogout(player)
	local playerId = player:getGuid() -- get playerid
    local outfit = player:getOutfit()  -- get player outfit
	if nextUseStaminaTime[playerId] then
		nextUseStaminaTime[playerId] = nil
	end
    
    
    --[[local shaderClientId = outfit.lookShader or 0 -- check lookShader

    local query = "UPDATE players SET shader_id = " .. shaderClientId .. " WHERE id = " .. playerId
    db.query(query)]]

    return true
end
