local cellArenaRewardChest = Action()

function cellArenaRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not CellArenaQuest or not CellArenaQuest.claimChestReward then
    return true
  end

  local success, response = CellArenaQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

cellArenaRewardChest:aid(60085)
cellArenaRewardChest:register()