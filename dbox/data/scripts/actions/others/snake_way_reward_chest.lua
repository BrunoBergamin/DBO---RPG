local snakeWayRewardChest = Action()

function snakeWayRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not SnakeWayTrial or not SnakeWayTrial.claimChestReward then
    return true
  end

  local success, response = SnakeWayTrial.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

snakeWayRewardChest:aid(60045)
snakeWayRewardChest:register()