local legacyTrialRewardChest = Action()

function legacyTrialRewardChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
  if not LegacyTrial or not LegacyTrial.claimFinalChest then
    return true
  end

  local success, response = LegacyTrial.claimFinalChest(player)
  player:sendTextMessage(success and MESSAGE_EVENT_ADVANCE or MESSAGE_INFO_DESCR, response)

  if success then
    player:getPosition():sendMagicEffect(CONST_ME_GIFT_WRAPS)
  end

  return true
end

legacyTrialRewardChest:aid(60166)
legacyTrialRewardChest:register()