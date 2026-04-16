local namekWarRewardChest = Action()

function namekWarRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not NamekWarQuest or not NamekWarQuest.claimChestReward then
    return true
  end

  local success, response = NamekWarQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

namekWarRewardChest:aid(60116)
namekWarRewardChest:register()