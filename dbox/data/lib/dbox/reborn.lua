function Player:getReborn(level, vocation)
    local playerId = self:getGuid()

    if not playerId then
        return false
    end

    self:setStorageValue(30022, playerId)
    self:setStorageValue(30023, 4)
    self:setStorageValue(30024, self:getLevel())

    self:setMaxHealth(self:getHealth()+100000)
    self:setMaxMana(self:getMana()+100000)

    self:addHealth(100000)
    self:addMana(100000)
    
    self:remove()

    local query1 = "UPDATE `players` SET `level` = " .. level .. " WHERE `id` = " .. playerId .. ";"
    local query2 = "UPDATE `players` SET `vocation` = " .. vocation .. " WHERE `id` = " .. playerId .. ";"

    db.query(query1)
    db.query(query2)

    return true
end
