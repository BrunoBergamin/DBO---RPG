local kaiohTrainingBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function kaiohTrainingBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca do planeta do Sr. Kaioh ainda esta descarregando.')
    return true
  end

  if not KaiohTraining or not KaiohTraining.activateBossLever then
    return true
  end

  local success, response = KaiohTraining.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

kaiohTrainingBossLever:aid(60054)
kaiohTrainingBossLever:register()