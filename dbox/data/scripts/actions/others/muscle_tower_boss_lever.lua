local muscleTowerBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function muscleTowerBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca da Muscle Tower ainda esta descarregando.')
    return true
  end

  if not MuscleTowerQuest or not MuscleTowerQuest.activateBossLever then
    return true
  end

  local success, response = MuscleTowerQuest.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

muscleTowerBossLever:aid(60106)
muscleTowerBossLever:register()