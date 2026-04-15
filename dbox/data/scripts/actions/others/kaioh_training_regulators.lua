local function resetRegulator(position)
  local tile = Tile(position)
  local lever = tile and tile:getItemById(1946) or nil
  if lever then
    lever:transform(1945)
  end
end

local function registerKaiohRegulator(aid)
  local action = Action()

  function action.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not KaiohTraining or not KaiohTraining.activateRegulator then
      return true
    end

    local success, response = KaiohTraining.activateRegulator(player, item:getActionId())
    player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

    if success and item:getId() == 1945 then
      item:transform(1946)
      addEvent(resetRegulator, 2000, item:getPosition())
    end
    return true
  end

  action:aid(aid)
  action:register()
end

registerKaiohRegulator(60056)
registerKaiohRegulator(60057)
registerKaiohRegulator(60058)