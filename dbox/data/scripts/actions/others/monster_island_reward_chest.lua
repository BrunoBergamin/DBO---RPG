local monsterIslandRewardChest = Action()

function monsterIslandRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not MonsterIslandQuest or not MonsterIslandQuest.claimChestReward then
    return true
  end

  local success, response = MonsterIslandQuest.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

monsterIslandRewardChest:aid(60095)
monsterIslandRewardChest:register()