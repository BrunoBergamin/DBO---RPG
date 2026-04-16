local storage = 40006
local timeSpell = 120
local storageDead = 40008

local function transform(playerId, defaultLooktype)
    local player = Player(playerId)
    if not player then
        return false
    end

    local outfitConfig = { lookType = 333 }
    player:setOutfit(outfitConfig)

    player:setStorageValue(storageDead, 1)

    addEvent(function()
        local player = Player(playerId)
        if player then
            player:setOutfit({ lookType = defaultLooktype })
        end
    end, 5000)
end

function onCastSpell(creature, variant)
    local player = Player(creature)
    if player:getExhaustion(storage) <= 0 then
        player:setExhaustion(storage, timeSpell)

        local online = true
        if player.isOnline ~= nil then
            online = player:isOnline()
        end
        

        addEvent(function(creatureId)
            local creature = Player(creatureId)
            if creature and creature:isPlayer() then
                if player:getStorageValue(storageDead) == 1 then
                    player:setStorageValue(storageDead, -1)
                    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Extra Vida Desativada!")
                end
            end
        end, 5000, creature:getId())

        if online then
            local defaultLooktype = player:getOutfit().lookType
            transform(player:getId(), defaultLooktype)
        end
    else
        player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Você está exausto.')
        return false
    end
    return true
end
