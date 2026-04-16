local storage = 40006
local timeSpell = 120

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 122)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -70, -70, -75, -75)

local function castSpellEvent(creatureId, variant)
    local creature = Creature(creatureId)
    if not creature then
        return
    end
    combat:execute(creature, variant)
end

local function efeit1(creatureId, targetId)
  local creature = Creature(creatureId)
  local target = Creature(targetId)
  if not creature or not target then
      return
  end
  local position = target:getPosition()
  position.x = position.x + 1
  position.y = position.y
  position:sendMagicEffect(167)
end

local function falar(cid)
    local creature = Creature(cid)
    creature:say("Channeling...", TALKTYPE_MONSTER_SAY)
end

function onCastSpell(creature, variant)
  if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		
    local target = creature:getTarget()
		if not target then return false end

		addEvent(falar, 0, creature:getId())
		addEvent(falar, 1000, creature:getId())
		addEvent(falar, 2000, creature:getId())
		addEvent(falar, 3000, creature:getId())
		addEvent(falar, 4000, creature:getId())
		addEvent(castSpellEvent, 4220, creature:getId(), variant)
    addEvent(function(creatureId)
      local creature = Creature(creatureId)
      if creature and creature:isPlayer() then
          efeit1(creature:getId(), target:getId())
      end
    end, 4350, creature:getId())

  else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return false
end