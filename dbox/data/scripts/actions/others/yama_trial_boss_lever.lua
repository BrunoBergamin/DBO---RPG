local yamaTrialBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function yamaTrialBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca do tribunal de Yama ainda esta descarregando.')
    return true
  end

  if not YamaTrial or not YamaTrial.activateBossLever then
    return true
  end

  local success, response = YamaTrial.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

yamaTrialBossLever:aid(60064)
yamaTrialBossLever:register()