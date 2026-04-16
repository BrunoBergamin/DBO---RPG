local function resetSealLever(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

local function registerSnakeWaySeal(aid)
  local action = Action()

  function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not SnakeWayTrial or not SnakeWayTrial.activateSeal then
      return true
    end

    local success, response = SnakeWayTrial.activateSeal(player, item:getActionId())
    player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

    if success and item:getId() == 1945 then
      item:transform(1946)
      addEvent(resetSealLever, 2000, item:getPosition())
    end
    return true
  end

  action:aid(aid)
  action:register()
end

registerSnakeWaySeal(60047)
registerSnakeWaySeal(60048)
registerSnakeWaySeal(60049)