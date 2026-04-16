local DASH_COOLDOWN = 350
local lastDashAt = 0

function requestDash(distance)
  if not g_game.isOnline() then
    return false
  end

  local now = g_clock.millis()
  if now < lastDashAt + DASH_COOLDOWN then
    return false
  end

  lastDashAt = now
  local state = modules.game_aura.getState()
  local dashDistance = distance or state.dashDistance or 2
  return modules.game_aura.sendAction('dash', { distance = dashDistance })
end