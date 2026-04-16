local function registerLayerChest(actionId, layerIndex)
  local layerChest = Action()

  function layerChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not BrolyTowerQuest or not BrolyTowerQuest.claimLayerChest then
      return true
    end

    local success, response = BrolyTowerQuest.claimLayerChest(player, layerIndex)
    player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

    if success then
      player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
    end

    return true
  end

  layerChest:aid(actionId)
  layerChest:register()
end

registerLayerChest(60146, 1)
registerLayerChest(60147, 2)
registerLayerChest(60148, 3)
registerLayerChest(60149, 4)

local brolyTowerFinalChest = Action()

function brolyTowerFinalChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not BrolyTowerQuest or not BrolyTowerQuest.claimFinalChest then
    return true
  end

  local success, response = BrolyTowerQuest.claimFinalChest(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end

  return true
end

brolyTowerFinalChest:aid(60151)
brolyTowerFinalChest:register()