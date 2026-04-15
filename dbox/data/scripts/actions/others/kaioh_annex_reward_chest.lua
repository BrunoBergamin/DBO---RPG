local kaiohAnnexRewardChest = Action()

function kaiohAnnexRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not KaiohAnnex or not KaiohAnnex.claimChestReward then
    return true
  end

  local success, response = KaiohAnnex.claimChestReward(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end
  return true
end

kaiohAnnexRewardChest:aid(60035)
kaiohAnnexRewardChest:register()