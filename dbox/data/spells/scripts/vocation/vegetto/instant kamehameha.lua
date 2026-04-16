local storage = 40006
local timeSpell = 30

local combatNorth = Combat()
combatNorth:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatNorth:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -50, -55, -55)

local combatEast = Combat()
combatEast:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatEast:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -50, -55, -55)

local combatSouth = Combat()
combatSouth:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatSouth:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -50, -55, -55)

local combatWest = Combat()
combatWest:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatWest:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -50, -55, -55)

local function showDirectionEffect(creature, effectX, effectY)
    local position = creature:getPosition()
    local direction = creature:getDirection()

    if direction == DIRECTION_NORTH then
        position.y = position.y
        position.x = position.x + 1
        position:sendMagicEffect(290) -- up
    elseif direction == DIRECTION_EAST then
        position.x = position.x + 7
        position.y = position.y + 1
        position:sendMagicEffect(287) -- right
    elseif direction == DIRECTION_SOUTH then
        position.y = position.y + 7
        position.x = position.x + 1
        position:sendMagicEffect(289) -- down
    elseif direction == DIRECTION_WEST then
        position.x = position.x
        position.y = position.y + 1
        position:sendMagicEffect(288) -- left
    end
end

function onCastSpell(creature, variant)
    if creature:getExhaustion(storage) <= 0 then
        creature:setExhaustion(storage, timeSpell)

        local target = creature:getTarget()
        if not target or not target:isCreature() then
            return false
        end

        local targetPos = target:getPosition()
        local offsetX = 0
        local offsetY = 0
        local teleportPos1 = Position(targetPos.x + offsetX - 1, targetPos.y + offsetY, targetPos.z)
        local teleportPos2 = Position(targetPos.x + offsetX + 1, targetPos.y + offsetY, targetPos.z)
        local teleportPos3 = Position(targetPos.x + offsetX, targetPos.y + offsetY + 1, targetPos.z)

        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end
        
        if online then
            
            addEvent(function(creatureId)
                if creature and creature:isPlayer() then
                    creature:teleportTo(teleportPos1, false)
                    local position = creature:getPosition()
                    position.x = position.x
                    position.y = position.y
                    position:sendMagicEffect(12071)
                end
            end, 0, creature:getId())
            addEvent(function(creatureId)
                if creature and creature:isPlayer() then
                    creature:teleportTo(teleportPos2, false)
                    local position = creature:getPosition()
                    position.x = position.x
                    position.y = position.y
                    position:sendMagicEffect(207)
                end
            end, 350, creature:getId())
            addEvent(function(creatureId)
                if creature and creature:isPlayer() then
                    creature:teleportTo(teleportPos3, false)
                    local position = creature:getPosition()
                    position.x = position.x
                    position.y = position.y
                    position:sendMagicEffect(207)
                end
            end, 700, creature:getId())
        end

        creature:say("Instant...", TALKTYPE_MONSTER_SAY)
        addEvent(function(creatureId)
            local creature = Creature(creatureId)
            if creature and creature:isPlayer() then
                creature:say("Kamee...", TALKTYPE_MONSTER_SAY)
            end
        end, 0, creature:getId())
        addEvent(function(creatureId)
            local creature = Creature(creatureId)
            if creature and creature:isPlayer() then
                creature:say("Hamee...", TALKTYPE_MONSTER_SAY)
            end
        end, 300, creature:getId())

        addEvent(function(creatureId)
            local creature = Creature(creatureId)
            if creature and creature:isPlayer() then
                creature:say("Haaaa!!!", TALKTYPE_MONSTER_SAY)
                local direction = creature:getDirection()
                if direction == DIRECTION_NORTH then
                    combatNorth:execute(creature, variant)
                    showDirectionEffect(creature, CONST_ME_ENERGYAREA)
                elseif direction == DIRECTION_EAST then
                    combatEast:execute(creature, variant)
                    showDirectionEffect(creature, CONST_ME_ENERGYAREA)
                elseif direction == DIRECTION_SOUTH then
                    combatSouth:execute(creature, variant)
                    showDirectionEffect(creature, CONST_ME_ENERGYAREA)
                elseif direction == DIRECTION_WEST then
                    combatWest:execute(creature, variant)
                    showDirectionEffect(creature, CONST_ME_ENERGYAREA)
                end
            end
        end, 1100, creature:getId())
    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL, 'You are exhausted.')
        return false
    end
    return false
end
