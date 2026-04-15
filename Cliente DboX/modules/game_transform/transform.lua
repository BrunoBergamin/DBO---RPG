local SYNC_DELAY = 350

local function sendCommand(text)
  if not g_game.isOnline() then
    return false
  end

  g_game.talk(text)
  modules.game_aura.requestSyncSoon(SYNC_DELAY)
  return true
end

function requestTransform()
  return sendCommand('!transform')
end

function requestRevert()
  return sendCommand('!revert')
end

function toggle()
  local state = modules.game_aura.getState()
  if state and state.transformed then
    return requestRevert()
  end
  return requestTransform()
end