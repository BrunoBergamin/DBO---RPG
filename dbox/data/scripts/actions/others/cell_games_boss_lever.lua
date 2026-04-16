local cellGamesBossLever = Action()

local function resetLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

function cellGamesBossLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if item:getId() == 1946 then
    player:sendTextMessage(MESSAGE_STATUS_SMALL, 'A alavanca do Cell Games ainda esta descarregando.')
    return true
  end

  if not CellGamesQuest or not CellGamesQuest.activateBossLever then
    return true
  end

  local success, response = CellGamesQuest.activateBossLever(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    item:transform(1946)
    addEvent(resetLever, 5000, item:getPosition())
  end
  return true
end

cellGamesBossLever:aid(60135)
cellGamesBossLever:register()