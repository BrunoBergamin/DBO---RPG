local storage = 40006
local timeSpell = 60

local combat = Combat()
combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, 112)
combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -30, -30, -35, -35)

local condition = Condition(CONDITION_MUTED)
condition:setParameter(CONDITION_PARAM_TICKS, 10000)
condition:setParameter(CONDITION_PARAM_BUFF_SPELL, true)

local function castSpellEvent(creatureId, variant)
    local creature = Creature(creatureId)
    if not creature then
        return
    end
    combat:execute(creature, variant)
end

function onTargetCreature(player, target)
  local outfit = target:getOutfit()
  local defaultLooktype = outfit.lookType
  outfit.lookType = 361
  target:setOutfit(outfit)
  target:setMovementBlocked(true)

  player:addCondition(condition)

  addEvent(function(targetId, lookType)
    local target = Creature(targetId)
    if not target then
      return false
    end

    local outfit = target:getOutfit()
    outfit.lookType = lookType
    target:setOutfit(outfit)
    target:setMovementBlocked(false)
    
  end, 3500, target:getId(), defaultLooktype)
end

combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreature")

local function efeit1(creatureId, targetId)
  local creature = Creature(creatureId)
  local target = Creature(targetId)
  if not creature or not target then
      return
  end
  local position = target:getPosition()
  position.x = position.x
  position.y = position.y
  position:sendMagicEffect(14)
end

local function falar(cid)
    local creature = Creature(cid)
    creature:say("Maaaafuuuuu", TALKTYPE_MONSTER_SAY)
	addEvent( function() creature:say("Baaaaaaa!!", TALKTYPE_MONSTER_SAY) end, 200)
end

function onCastSpell(creature, variant)
  if creature:getExhaustion(storage) <= 0 then
		creature:setExhaustion(storage, timeSpell)
		
    local target = creature:getTarget()
    if not target then return false end

    addEvent(falar, 0, creature:getId())
    addEvent(castSpellEvent, 400, creature:getId(), variant)
    addEvent(function(creatureId)
    local creature = Creature(creatureId)
        if creature and creature:isPlayer() then
            efeit1(creature:getId(), target:getId())
        end
    end, 470, creature:getId())
    
  else
		creature:sendTextMessage(MESSAGE_STATUS_SMALL,'You are exausted.')
		return false
	end
    return false
end