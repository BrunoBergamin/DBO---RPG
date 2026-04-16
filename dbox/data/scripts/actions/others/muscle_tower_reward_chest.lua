local muscleTowerRewardChest = Action()

function muscleTowerRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not MuscleTowerQuest or not MuscleTowerQuest.claimChestReward then
    return true
  end

  local success, response = MuscleTowerQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

muscleTowerRewardChest:aid(60107)
muscleTowerRewardChest:register()