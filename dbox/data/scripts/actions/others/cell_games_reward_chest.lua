local cellGamesRewardChest = Action()

function cellGamesRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not CellGamesQuest or not CellGamesQuest.claimChestReward then
    return true
  end

  local success, response = CellGamesQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

cellGamesRewardChest:aid(60136)
cellGamesRewardChest:register()