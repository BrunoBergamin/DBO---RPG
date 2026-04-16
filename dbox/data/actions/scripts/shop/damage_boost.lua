function onUse(player, item, fromPosition, target, toPosition, isHotkey)
    if not DboSystem or not DboSystem.hasShopDamageBoost or not DboSystem.enableShopDamageBoost then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Sistema de bonus indisponivel no momento.")
        return true
    end

    if DboSystem.hasShopDamageBoost(player) then
        player:sendTextMessage(MESSAGE_STATUS_SMALL, "Voce ja possui o bonus permanente de +15% de dano.")
        return true
    end

    DboSystem.enableShopDamageBoost(player)
    item:remove(1)
    player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, "Damage Scroll consumido: +15% de dano ativado com sucesso.")
    return true
end