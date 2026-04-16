function Player.setExhaustion(self, value, time)
    self:setStorageValue(value, time + os.time())
end

function Player.getExhaustion(self, value)
    local storage = self:getStorageValue(value)
    if not storage or storage <= os.time() then
        return 0
    end

    return storage - os.time()
end

function Player:hasExhaustion(value)
    return self:getExhaustion(value) >= os.time() and true or false
end

function Player.newPositionDoor(player, toPosition)
    local playerPos = player:getPosition()
    local dif = {x = toPosition.x - (playerPos.x - toPosition.x), y = toPosition.y - (playerPos.y - toPosition.y), z = playerPos.z}
    local positions = {
        {x = dif.x, y = toPosition.y, z = dif.z},
        {x = toPosition.x, y = dif.y, z = dif.z}
    }
    local tpPos = {}
    if Tile(positions[1]) and Tile(positions[1]):isWalkable() then
        tpPos = positions[1]
    else
        tpPos = positions[2]
    end
    player:teleportTo(tpPos)
    doSendMagicEffect(tpPos, CONST_ME_TELEPORT)
end

function Player.sendCancelTarget(self)
    local msg = NetworkMessage()
    msg:addByte(0xA3)
    msg:addU32(0x00)
    msg:sendToPlayer(self)
    msg:delete()
end