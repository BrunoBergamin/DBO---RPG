local timeChamberRewardChest = Action()

function timeChamberRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not TimeChamberQuest or not TimeChamberQuest.claimChestReward then
    return true
  end

  local success, response = TimeChamberQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

timeChamberRewardChest:aid(60125)
timeChamberRewardChest:register()