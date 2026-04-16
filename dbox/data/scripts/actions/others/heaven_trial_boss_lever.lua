local heavenTrialBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function heavenTrialBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca da arena celestial ainda esta descarregando.')
    return true
  end

  if not HeavenTrial or not HeavenTrial.activateBossLever then
    return true
  end

  local success, response = HeavenTrial.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

heavenTrialBossLever:aid(60074)
heavenTrialBossLever:register()