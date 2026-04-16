local kaiohTrainingRewardChest = Action()

function kaiohTrainingRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not KaiohTraining or not KaiohTraining.claimChestReward then
    return true
  end

  local success, response = KaiohTraining.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

kaiohTrainingRewardChest:aid(60055)
kaiohTrainingRewardChest:register()