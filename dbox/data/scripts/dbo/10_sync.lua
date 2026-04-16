local dboClientLogin = CreatureEvent('DboClientLogin')

function dboClientLogin.onLogin(player)
  DboSystem.setTransformed(player, DboSystem.isTransformed(player))
  player:registerEvent('DboExtendedOpcode')
  player:registerEvent('DboBudokaiDeath')
  player:registerEvent('DboBudokaiLogout')
  player:registerEvent('KaiohAnnexKill')
  player:registerEvent('SnakeWayKill')
  player:registerEvent('KaiohTrainingKill')
  DboSystem.applyPlayerState(player)
  DboSystem.syncPlayer(player)
  return true
end

dboClientLogin:register()

local dboExtendedOpcode = CreatureEvent('DboExtendedOpcode')

function dboExtendedOpcode.onExtendedOpcode(player, opcode, buffer)
  if opcode ~= DBO_OPCODE then
    return true
  end

  local ok, payload = pcall(function()
    return json.decode(buffer)
  end)
  if not ok or type(payload) ~= 'table' then
    return true
  end

  local action = payload.action
  local data = payload.data or {}

  if action == 'sync' then
    DboSystem.syncPlayer(player)
  elseif action == 'dash' then
    DboSystem.tryDash(player, data.distance)
    DboSystem.syncPlayer(player)
  elseif action == 'cycleAura' then
    DboSystem.cycleAura(player)
    DboSystem.syncPlayer(player)
  elseif action == 'setAura' then
    if DboSystem.setSelectedAura(player, data.auraId) then
      DboSystem.applyPlayerState(player)
    end
    DboSystem.syncPlayer(player)
  elseif action == 'joinBudokai' then
    DboSystem.joinBudokai(player)
    DboSystem.syncPlayer(player)
  elseif action == 'leaveBudokai' then
    DboSystem.leaveBudokai(player)
    DboSystem.syncPlayer(player)
  end

  return true
end

dboExtendedOpcode:register()

local dboBudokaiDeath = CreatureEvent('DboBudokaiDeath')

function dboBudokaiDeath.onDeath(player, corpse, killer, mostDamageKiller, lastHitUnjustified, mostDamageUnjustified)
  DboSystem.onBudokaiPlayerDeath(player, killer or mostDamageKiller)
  return true
end

dboBudokaiDeath:register()

local dboBudokaiLogout = CreatureEvent('DboBudokaiLogout')

function dboBudokaiLogout.onLogout(player)
  DboSystem.onBudokaiPlayerLogout(player)
  return true
end

dboBudokaiLogout:register()