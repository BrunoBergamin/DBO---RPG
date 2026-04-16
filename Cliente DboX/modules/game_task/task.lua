local DBO_TASK_OPCODE = 196

local taskWindow = nil
local taskButton = nil
local helperLabel = nil
local statusLabel = nil
local searchTask = nil
local taskList = nil
local detailTitle = nil
local descriptionLabel = nil
local levelLabel = nil
local progressLabel = nil
local completionLabel = nil
local rewardExpLabel = nil
local monsterList = nil
local rewardList = nil
local startButton = nil
local cancelButton = nil
local claimButton = nil

local tasks = {}
local selectedTaskIndex = 0
local activeTaskIndex = 0

local function formatNumber(value)
  local formatted = tostring(math.floor(tonumber(value) or 0))
  while true do
    local replaced, count = formatted:gsub('^(%-?%d+)(%d%d%d)', '%1.%2')
    formatted = replaced
    if count == 0 then
      break
    end
  end

  return formatted
end

local function sendAction(action, data)
  if not g_game.isOnline() or not g_game.getFeature(GameExtendedOpcode) then
    return
  end

  local protocolGame = g_game.getProtocolGame()
  if not protocolGame then
    return
  end

  protocolGame:sendExtendedJSONOpcode(DBO_TASK_OPCODE, { action = action, data = data or {} })
end

local function updateStatus(text, color)
  if not statusLabel then
    return
  end

  statusLabel:setText(text or '')
  statusLabel:setColor(color or '#a9a9a9')
end

local function clearList(listWidget)
  while listWidget and listWidget:getChildCount() > 0 do
    local child = listWidget:getLastChild()
    listWidget:destroyChildren(child)
  end
end

local function requestInit()
  sendAction('init')
end

local function buildOutfit(monsterData)
  local lookType = tonumber(monsterData.lookType) or 0
  if lookType <= 0 then
    return { type = 0 }
  end

  return {
    type = lookType,
    head = tonumber(monsterData.lookHead) or 0,
    body = tonumber(monsterData.lookBody) or 0,
    legs = tonumber(monsterData.lookLegs) or 0,
    feet = tonumber(monsterData.lookFeet) or 0,
    addons = tonumber(monsterData.lookAddons) or 0,
  }
end

local function getTaskByIndex(taskIndex)
  for _, task in ipairs(tasks) do
    if task.index == taskIndex then
      return task
    end
  end

  return nil
end

local function getSelectedTask()
  return getTaskByIndex(selectedTaskIndex)
end

local function refreshActionButtons(task)
  startButton:setEnabled(false)
  cancelButton:setEnabled(false)
  claimButton:setEnabled(false)

  if not task then
    return
  end

  if task.active then
    cancelButton:setEnabled(true)
    claimButton:setEnabled(task.readyToClaim == true)
    return
  end

  if (activeTaskIndex or 0) > 0 then
    return
  end

  if task.available then
    startButton:setEnabled(true)
  end
end

local function renderMonsterList(task)
  clearList(monsterList)

  for _, monsterData in ipairs(task and task.monsterList or {}) do
    local preview = g_ui.createWidget('DboTaskMonsterPreview', monsterList)
    preview:setTooltip(monsterData.name or '')
    preview:setOutfit(buildOutfit(monsterData))
  end
end

local function renderRewardList(task)
  clearList(rewardList)

  for _, reward in ipairs(task and task.rewards or {}) do
    local entry = g_ui.createWidget('DboTaskRewardEntry', rewardList)
    entry.icon:setItemId(reward.clientId or reward.itemId or 0)
    entry.count:setText('x' .. (reward.count or 0))
    entry:setTooltip(string.format('%dx %s', reward.count or 0, reward.name or ''))
  end
end

local function renderDetails()
  local task = getSelectedTask()
  if not task then
    detailTitle:setText('Selecione um contrato')
    descriptionLabel:setText('Nenhum contrato selecionado.')
    levelLabel:setText('')
    progressLabel:setText('')
    completionLabel:setText('')
    rewardExpLabel:setText('')
    clearList(monsterList)
    clearList(rewardList)
    refreshActionButtons(nil)
    return
  end

  detailTitle:setText(task.name or 'Contrato')
  descriptionLabel:setText(task.description or '')
  levelLabel:setText(string.format('Level recomendado: %d | Status: %s', task.recommendedLevel or 0, task.stateText or ''))
  progressLabel:setText(string.format('Progresso atual: %d/%d alvos.', task.kill or 0, task.monsterCount or 0))
  completionLabel:setText(string.format('Conclusoes totais: %d', task.completionCount or 0))
  rewardExpLabel:setText(string.format('Reward de experiencia: %s', formatNumber(task.experience or 0)))

  renderMonsterList(task)
  renderRewardList(task)
  refreshActionButtons(task)
end

local function renderTaskList()
  clearList(taskList)

  local searchText = (searchTask:getText() or ''):lower()
  local firstVisibleIndex = 0

  for _, task in ipairs(tasks) do
    local haystack = string.format('%s %s', task.name or '', task.description or ''):lower()
    for _, monsterData in ipairs(task.monsterList or {}) do
      haystack = haystack .. ' ' .. (monsterData.name or ''):lower()
    end

    if searchText == '' or haystack:find(searchText, 1, true) then
      local row = g_ui.createWidget('DboTaskEntry', taskList)
      row.taskIndex = task.index
      row.creature:setOutfit(buildOutfit((task.monsterList or {})[1] or {}))
      row.name:setText(task.name or 'Contrato')
      row.meta:setText(string.format('Level %d | Exp %s', task.recommendedLevel or 0, formatNumber(task.experience or 0)))
      row.state:setText(task.stateText or '')

      if task.readyToClaim then
        row.state:setColor('#72d68b')
      elseif task.active then
        row.state:setColor('#f0d36f')
      elseif not task.available then
        row.state:setColor('#ff8c8c')
      else
        row.state:setColor('#a9a9a9')
      end

      row.onClick = function()
        selectedTaskIndex = task.index
        taskList:focusChild(row)
        renderDetails()
      end

      if firstVisibleIndex == 0 then
        firstVisibleIndex = task.index
      end
    end
  end

  if not getTaskByIndex(selectedTaskIndex) then
    selectedTaskIndex = activeTaskIndex > 0 and activeTaskIndex or firstVisibleIndex
  end

  for _, child in ipairs(taskList:getChildren()) do
    if child.taskIndex == selectedTaskIndex then
      taskList:focusChild(child)
      break
    end
  end

  renderDetails()
end

local function doStartTask()
  local task = getSelectedTask()
  if not task then
    updateStatus('Selecione um contrato antes de iniciar.', '#ff7a7a')
    displayErrorBox('Task invalida', 'Selecione um contrato antes de iniciar.')
    return
  end

  sendAction('start', { taskIndex = task.index })
end

local function doCancelTask()
  if (activeTaskIndex or 0) <= 0 then
    updateStatus('Nao existe task ativa para cancelar.', '#ff7a7a')
    displayErrorBox('Sem task ativa', 'Nao existe task ativa para cancelar.')
    return
  end

  sendAction('cancel', { taskIndex = activeTaskIndex })
end

local function doClaimTask()
  local task = getSelectedTask()
  if not task or not task.active then
    updateStatus('Selecione a task ativa antes de tentar resgatar o reward.', '#ff7a7a')
    displayErrorBox('Task invalida', 'Selecione a task ativa antes de tentar resgatar o reward.')
    return
  end

  sendAction('claim', { taskIndex = task.index })
end

function show()
  if not taskWindow then
    return
  end

  taskWindow:show()
  taskWindow:raise()
  taskWindow:focus()
  if taskButton then
    taskButton:setOn(true)
  end

  if g_game.isOnline() then
    requestInit()
  end
end

function hide()
  if not taskWindow then
    return
  end

  taskWindow:hide()
  if taskButton then
    taskButton:setOn(false)
  end
end

function toggle()
  if not taskWindow then
    return
  end

  if taskWindow:isVisible() then
    hide()
  else
    show()
  end
end

local function onGameStart()
  requestInit()
end

local function onGameEnd()
  hide()
  tasks = {}
  selectedTaskIndex = 0
  activeTaskIndex = 0
  updateStatus('Nenhum contrato sincronizado nesta sessao.', '#a9a9a9')
  if searchTask then
    searchTask:clearText()
  end
end

local function onExtendedJSONOpcode(protocol, opcode, payload)
  if opcode ~= DBO_TASK_OPCODE or type(payload) ~= 'table' then
    return
  end

  local action = payload.action
  local status = payload.status
  local data = payload.data or {}

  if action == 'sync' then
    tasks = data.tasks or {}
    activeTaskIndex = tonumber(data.activeTaskIndex) or 0

    if helperLabel and data.helperText then
      helperLabel:setText(data.helperText)
    end

    updateStatus(data.summaryText or 'Contratos sincronizados.', '#a9a9a9')
    renderTaskList()
    return
  end

  if action == 'notice' then
    local title = data.title or (status == 'success' and 'Contratos DBO' or 'Erro')
    local message = data.message or ''
    updateStatus(message, status == 'success' and '#72d68b' or '#ff7a7a')
    if message ~= '' then
      if status == 'success' then
        displayInfoBox(title, message)
      else
        displayErrorBox(title, message)
      end
    end
  end
end

function init()
  connect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  ProtocolGame.registerExtendedJSONOpcode(DBO_TASK_OPCODE, onExtendedJSONOpcode)

  taskWindow = g_ui.displayUI('task')
  taskWindow:hide()

  helperLabel = taskWindow:getChildById('helperLabel')
  statusLabel = taskWindow:getChildById('statusLabel')
  searchTask = taskWindow:getChildById('searchTask')
  taskList = taskWindow:getChildById('taskList')
  detailTitle = taskWindow:getChildById('detailTitle')
  descriptionLabel = taskWindow:getChildById('descriptionLabel')
  levelLabel = taskWindow:getChildById('levelLabel')
  progressLabel = taskWindow:getChildById('progressLabel')
  completionLabel = taskWindow:getChildById('completionLabel')
  rewardExpLabel = taskWindow:getChildById('rewardExpLabel')
  monsterList = taskWindow:getChildById('monsterList')
  rewardList = taskWindow:getChildById('rewardList')
  startButton = taskWindow:getChildById('startButton')
  cancelButton = taskWindow:getChildById('cancelButton')
  claimButton = taskWindow:getChildById('claimButton')

  searchTask.onTextChange = function()
    renderTaskList()
  end
  startButton.onClick = doStartTask
  cancelButton.onClick = doCancelTask
  claimButton.onClick = doClaimTask

  updateStatus('Nenhum contrato sincronizado nesta sessao.', '#a9a9a9')
  renderDetails()

  taskButton = modules.client_topmenu.addRightGameToggleButton('taskButton', tr('Contratos') .. ' (Ctrl+J)', '/images/topbuttons/quest_tracker', toggle, false, 8)
  taskButton:setOn(false)
  g_keyboard.bindKeyDown('Ctrl+J', toggle)

  if g_game.isOnline() then
    onGameStart()
  end
end

function terminate()
  disconnect(g_game, {
    onGameStart = onGameStart,
    onGameEnd = onGameEnd
  })

  ProtocolGame.unregisterExtendedJSONOpcode(DBO_TASK_OPCODE)
  g_keyboard.unbindKeyDown('Ctrl+J')

  if taskButton then
    taskButton:destroy()
    taskButton = nil
  end

  if taskWindow then
    taskWindow:destroy()
    taskWindow = nil
  end

  helperLabel = nil
  statusLabel = nil
  searchTask = nil
  taskList = nil
  detailTitle = nil
  descriptionLabel = nil
  levelLabel = nil
  progressLabel = nil
  completionLabel = nil
  rewardExpLabel = nil
  monsterList = nil
  rewardList = nil
  startButton = nil
  cancelButton = nil
  claimButton = nil
  tasks = {}
  selectedTaskIndex = 0
  activeTaskIndex = 0
end