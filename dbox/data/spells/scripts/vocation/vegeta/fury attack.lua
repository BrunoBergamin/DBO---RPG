local storage = 40006
local timeSpell = 30

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -10, -10, -12, -12)

local function castSpellEvent(cid, variant)
    local creature = Creature(cid)
    if not creature then
        return
    end
    combat:execute(creature, variant)
end

local function teleportBack(cid, startPos)
    local creature = Creature(cid)
    if creature and creature:isPlayer() then
        creature:teleportTo(startPos, false)
		local position = creature:getPosition()
			position.x = position.x
			position.y = position.y
			position:sendMagicEffect(11)
    end
end

function onCastSpell(creature, variant)	
    local player = Player(creature)
    if creature:getExhaustion(storage) <= 0 then
        creature:setExhaustion(storage, timeSpell)

        local target = creature:getTarget()
        if not target or not target:isCreature() then
            return false
        end

        local startPos = creature:getPosition()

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
            end, 800, creature:getId())

            addEvent(castSpellEvent, 100, creature:getId(), variant)
            addEvent(castSpellEvent, 350, creature:getId(), variant)
            addEvent(castSpellEvent, 850, creature:getId(), variant)
            addEvent(teleportBack, 1100, creature:getId(), startPos)
        end
    else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
        return false
    end
    return true
end
