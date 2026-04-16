function onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
  local player = Player(creature)
  if not player or not DboSystem then
    return primaryDamage, primaryType, secondaryDamage, secondaryType
  end

  if DboSystem.isPetGuardActive and DboSystem.isPetGuardActive(player) then
    return 0, primaryType, 0, secondaryType
  end

  if not DboSystem.triggerPetEmergency then
    return primaryDamage, primaryType, secondaryDamage, secondaryType
  end

  local totalDamage = math.max(0, primaryDamage) + math.max(0, secondaryDamage)
  if totalDamage < player:getHealth() then
    return primaryDamage, primaryType, secondaryDamage, secondaryType
  end

  local triggered = DboSystem.triggerPetEmergency(player)
  if triggered then
    return 0, primaryType, 0, secondaryType
  end

  return primaryDamage, primaryType, secondaryDamage, secondaryType
end