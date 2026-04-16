local timeChamberBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function timeChamberBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca da Sala do Tempo ainda esta descarregando.')
    return true
  end

  if not TimeChamberQuest or not TimeChamberQuest.activateBossLever then
    return true
  end

  local success, response = TimeChamberQuest.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

timeChamberBossLever:aid(60124)
timeChamberBossLever:register()