local yamaTrialRewardChest = Action()

function yamaTrialRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not YamaTrial or not YamaTrial.claimChestReward then
    return true
  end

  local success, response = YamaTrial.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

yamaTrialRewardChest:aid(60065)
yamaTrialRewardChest:register()