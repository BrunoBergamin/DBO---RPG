local dash = TalkAction('!dash')

function dash.onSay(player, words, param)
  local distance = tonumber(param) or DboSystem.visual.dashDistance
  DboSystem.tryDash(player, distance)
  DboSystem.syncPlayer(player)
  return false
end

dash:register()