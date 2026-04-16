local heavenTrialRewardChest = Action()

function heavenTrialRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not HeavenTrial or not HeavenTrial.claimChestReward then
    return true
  end

  local success, response = HeavenTrial.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

heavenTrialRewardChest:aid(60075)
heavenTrialRewardChest:register()