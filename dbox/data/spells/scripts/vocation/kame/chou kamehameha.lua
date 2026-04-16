local storage = 40004
local timeSpell = 5

local combatNorth = Combat()
combatNorth:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatNorth:setArea(createCombatArea(AREA_canudoBIG2))
combatNorth:setFormula(COMBAT_FORMULA_LEVELMAGIC, -65, -65, -70, -70)

local combatEast = Combat()
combatEast:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatEast:setArea(createCombatArea(AREA_canudoBIG3))
combatEast:setFormula(COMBAT_FORMULA_LEVELMAGIC, -65, -65, -70, -70)

local combatSouth = Combat()
combatSouth:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatSouth:setArea(createCombatArea(AREA_canudoBIG1))
combatSouth:setFormula(COMBAT_FORMULA_LEVELMAGIC, -65, -65, -70, -70)

local combatWest = Combat()
combatWest:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combatWest:setArea(createCombatArea(AREA_canudoBIG4))
combatWest:setFormula(COMBAT_FORMULA_LEVELMAGIC, -65, -65, -70, -70)

local function showDirectionEffect(creature, effectX, effectY)
    local position = creature:getPosition()
    local direction = creature:getDirection()

    if direction == DIRECTION_NORTH then
        position.y = position.y - 1
        position.x = position.x + 1
        position:sendMagicEffect(269) --cima
    elseif direction == DIRECTION_EAST then
        position.x = position.x + 6
        position.y = position.y + 1
        position:sendMagicEffect(268) -- direita
    elseif direction == DIRECTION_SOUTH then
        position.y = position.y + 6
        position.x = position.x + 1
        position:sendMagicEffect(269) --baixo
    elseif direction == DIRECTION_WEST then
        position.x = position.x - 1
        position.y = position.y + 1
        position:sendMagicEffect(268) -- esqueda
    end
end

function onCastSpell(creature, variant)
    if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)

            creature:say("Chouu...", TALKTYPE_MONSTER_SAY)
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
        end, 600, creature:getId())

    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
        return false
    end
    return false
end