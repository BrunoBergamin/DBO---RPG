local storage = 40006
local time = 30

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 102)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -30, -30, -35, -35)

function onTargetCreature(creature, target)
	local rounds = 3
	local dano = math.random(18000, 25000)
	creature:addDamageCondition(target, CONDITION_POISON, DAMAGELIST_VARYING_PERIOD, target:isPlayer() and dano or dano, {3, 3}, rounds)
end

combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local function castSpellEvent(creatureId, variant, targetId)
    local creature = Creature(creatureId)
    local target = Creature(targetId)
    if not creature or not target then
        return
    end
    combat:execute(creature, variant)
    local position = target:getPosition()
    position.x = position.x
    position.y = position.y
    position:sendMagicEffect(197)
end

function onCastSpell(creature, variant)
    if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, time)
	
		local target = creature:getTarget()
		if not target then return false end
        local online = true
        if creature.isOnline ~= nil then
            online = creature:isOnline()
        end
        
        if online then
            addEvent(function()
            creature:say("Burn!", TALKTYPE_MONSTER_SAY)
            end, 0)
            
            addEvent(function()
            creature:say("Receive this power!", TALKTYPE_MONSTER_SAY)
            end, 300)
            
            addEvent(function()
                castSpellEvent(creature:getId(), variant, target:getId())
            end, 600)
        end
    else
        creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return true
end