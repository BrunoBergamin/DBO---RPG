local aura = TalkAction('!aura')

local function hasStaffAccess(player)
  local group = player:getGroup()
  return group and group:getAccess() or false
end

function aura.onSay(player, words, param)
  local command = param and param:lower() or ''

  if command == '' or command == 'next' then
    DboSystem.cycleAura(player)
    DboSystem.syncPlayer(player)
    return false
  end

  if command == 'status' then
    local auraState = DboSystem.getActiveAura(player)
    local availableAuraIds = DboSystem.getAvailableAuraIds(player)
    local availableAuraNames = {}
    for _, auraId in ipairs(availableAuraIds) do
      local auraConfig = DboSystem.auras[auraId]
      table.insert(availableAuraNames, auraConfig.name)
    end

    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format('Aura ativa: %s | Desbloqueadas: %s', auraState.name, table.concat(availableAuraNames, ', ')))
    return false
  end

  local action, value = command:match('^(%S+)%s*(.-)$')
  if action == 'select' and value ~= '' then
    if DboSystem.setSelectedAura(player, tonumber(value)) then
      DboSystem.applyPlayerState(player)
      DboSystem.syncPlayer(player)
      player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Aura trocada com sucesso.')
    else
      player:sendCancelMessage('Aura invalida ou bloqueada.')
    end
    return false
  end

  if action == 'unlock' and value ~= '' then
    if not hasStaffAccess(player) then
      player:sendCancelMessage('Somente staff pode liberar auras de teste.')
      return false
    end

    if value ~= 'quest' and value ~= 'shop' then
      player:sendCancelMessage('Use !aura unlock quest ou !aura unlock shop.')
      return false
    end

    DboSystem.setAuraUnlock(player, value, true)
    DboSystem.syncPlayer(player)
    player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('Aura %s liberada para testes.', value))
    return false
  end

  player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, 'Comandos: !aura, !aura status, !aura select <id>, !aura unlock quest, !aura unlock shop')
  return false
end

aura:separator(' ')
aura:register()

local budokai = TalkAction('!budokai')

function budokai.onSay(player, words, param)
  local command = param and param:lower() or ''
  local action, value = command:match('^(%S+)%s*(.-)$')

  if command == '' or command == 'status' then
    local budokaiState = DboSystem.getBudokaiStatus(player)
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format('Budokai: %s | Arena: %s | Participantes: %d | Round: %s | Oponente: %s | Campeao: %s | Countdown: %ds', budokaiState.phaseLabel, budokaiState.arenaLabel or 'Bracket logico', budokaiState.participants, budokaiState.roundLabel ~= '' and budokaiState.roundLabel or '-', budokaiState.matchLabel ~= '' and budokaiState.matchLabel or '-', budokaiState.championName ~= '' and budokaiState.championName or '-', budokaiState.countdown))
    return false
  end

  if command == 'bracket' or command == 'round' then
    local budokaiState = DboSystem.getBudokaiStatus(player)
    player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format('Bracket: %s', budokaiState.bracketSummary))
    return false
  end

  if command == 'join' then
    DboSystem.joinBudokai(player)
    return false
  end

  if command == 'leave' then
    DboSystem.leaveBudokai(player)
    return false
  end

  if action == 'forcewin' and value ~= '' then
    if not hasStaffAccess(player) then
      player:sendCancelMessage('Somente staff pode forcar resultados de teste.')
      return false
    end

    local success, message = DboSystem.forceBudokaiWinnerByName(value)
    if success then
      player:sendTextMessage(MESSAGE_STATUS_SMALL, message)
    else
      player:sendCancelMessage(message)
    end
    return false
  end

  if action == 'test' and value ~= '' then
    if not hasStaffAccess(player) then
      player:sendCancelMessage('Somente staff pode usar o modo de teste do Budokai.')
      return false
    end

    local phase, seconds = value:match('^(%S+)%s*(%d*)$')
    seconds = tonumber(seconds)

    if phase == 'reset' then
      DboSystem.clearBudokaiWindowOverride()
      DboSystem.runtime.budokaiPhaseKey = ''
      DboSystem.cancelBudokaiEvent('Budokai de teste resetado pela staff.')
      return false
    end

    if phase ~= 'registration' and phase ~= 'active' and phase ~= 'closed' then
      player:sendCancelMessage('Use !budokai test registration|active|closed [segundos] ou !budokai test reset.')
      return false
    end

    if phase == 'registration' then
      seconds = seconds or DboSystem.budokai.testRegistrationSeconds
    elseif phase == 'active' then
      seconds = seconds or DboSystem.budokai.testFightSeconds
    else
      seconds = seconds or 60
    end

    DboSystem.setBudokaiWindowOverride(phase, seconds)
    if phase == 'active' then
      local activeWindow = DboSystem.getBudokaiWindow()
      DboSystem.runtime.budokaiPhaseKey = string.format('%s:%d', activeWindow.phase, activeWindow.eventDay)
      DboSystem.startBudokaiEvent(activeWindow)
    elseif phase == 'registration' then
      local registrationWindow = DboSystem.getBudokaiWindow()
      DboSystem.runtime.budokaiPhaseKey = string.format('%s:%d', registrationWindow.phase, registrationWindow.eventDay)
    else
      DboSystem.runtime.budokaiPhaseKey = ''
    end
    player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('Budokai de teste em fase %s por %d segundos.', phase, seconds))
    DboSystem.syncOnlinePlayers()
    return false
  end

  if action == 'setup' then
    if not hasStaffAccess(player) then
      player:sendCancelMessage('Somente staff pode configurar a arena do Budokai.')
      return false
    end

    local slotMap = {
      wait = 'waitPosition',
      lobby = 'waitPosition',
      exit = 'exitPosition',
      left = 'leftSpawn',
      right = 'rightSpawn',
      from = 'boundsFrom',
      to = 'boundsTo',
    }

    local setupAction = value ~= '' and value or 'status'
    local slotKey = slotMap[setupAction]

    if setupAction == 'status' then
      for _, line in ipairs(DboSystem.describeBudokaiArenaSetup()) do
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, line)
      end
      return false
    end

    if setupAction == 'reset' then
      DboSystem.clearBudokaiArenaPositions()
      DboSystem.syncOnlinePlayers()
      player:sendTextMessage(MESSAGE_STATUS_SMALL, 'Setup runtime da arena do Budokai limpo.')
      return false
    end

    if setupAction == 'export' then
      player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, DboSystem.exportBudokaiArenaSetup())
      return false
    end

    if not slotKey then
      player:sendCancelMessage('Use !budokai setup status|wait|exit|left|right|from|to|export|reset.')
      return false
    end

    DboSystem.setBudokaiArenaPosition(slotKey, player:getPosition())
    DboSystem.syncOnlinePlayers()
    player:sendTextMessage(MESSAGE_STATUS_SMALL, string.format('Posicao %s salva em runtime para o Budokai. Use !budokai setup status para revisar.', setupAction))
    return false
  end

  player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, 'Comandos: !budokai status, !budokai bracket, !budokai join, !budokai leave, !budokai test ..., !budokai forcewin <nome>, !budokai setup ...')
  return false
end

budokai:separator(' ')
budokai:register()