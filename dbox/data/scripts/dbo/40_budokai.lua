local budokaiTicker = GlobalEvent('DboBudokaiTicker')

function budokaiTicker.onThink(interval)
  local window = DboSystem.getBudokaiWindow()
  local phaseKey = string.format('%s:%d', window.phase, window.eventDay)

  DboSystem.cleanupBudokaiParticipants(window.eventDay)

  if DboSystem.runtime.budokaiPhaseKey ~= phaseKey then
    if window.phase == 'registration' then
      Game.broadcastMessage(string.format('[Budokai] Inscricoes abertas por %d minutos. Use !budokai join.', DboSystem.budokai.registrationMinutes), MESSAGE_STATUS_WARNING)
    elseif window.phase == 'active' then
      Game.broadcastMessage(string.format('[Budokai] Fase de combate iniciada. %d participantes confirmados.', DboSystem.getBudokaiParticipantCount(window.eventDay)), MESSAGE_STATUS_WARNING)
      DboSystem.startBudokaiEvent(window)
    elseif DboSystem.runtime.budokaiPhaseKey ~= '' then
      if DboSystem.runtime.budokaiEventDay > 0 and DboSystem.runtime.budokaiResolvedDay ~= DboSystem.runtime.budokaiEventDay then
        DboSystem.cancelBudokaiEvent('A janela do Budokai foi encerrada sem campeao definido.')
      end
      Game.broadcastMessage('[Budokai] Janela encerrada. O proximo torneio sera no proximo ciclo diario.', MESSAGE_STATUS_WARNING)
    end

    DboSystem.runtime.budokaiPhaseKey = phaseKey
    DboSystem.syncOnlinePlayers()
  end

  return true
end

budokaiTicker:interval(60000)
budokaiTicker:register()

local budokaiArenaTicker = GlobalEvent('DboBudokaiArenaTicker')

function budokaiArenaTicker.onThink(interval)
  DboSystem.onBudokaiArenaTick()
  return true
end

budokaiArenaTicker:interval(1000)
budokaiArenaTicker:register()