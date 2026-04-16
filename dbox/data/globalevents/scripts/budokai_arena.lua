BudokaiArenaRuntime = BudokaiArenaRuntime or {}

BudokaiArenaRuntime.config = {
  name = 'Budokai Arena',
  earthTownId = 2,
  groundId = 413,
  wallId = 371,
  npcName = 'Mestre do Budokai',
  earthNpcOffsets = {
    { x = 4, y = 0 },
    { x = 3, y = 1 },
    { x = 3, y = -1 },
    { x = 0, y = 4 },
    { x = 0, y = -4 },
    { x = -3, y = 1 },
    { x = -3, y = -1 },
  },
  waitingRoom = {
    fromPos = Position(6660, 5598, 7),
    toPos = Position(6672, 5614, 7),
  },
  arena = {
    fromPos = Position(6676, 5596, 7),
    toPos = Position(6696, 5616, 7),
  },
}

local config = BudokaiArenaRuntime.config

local function offsetPosition(position, offset)
  return Position(position.x + offset.x, position.y + offset.y, position.z)
end

local function ensureTile(position)
  local tile = Tile(position)
  if tile then
    return tile
  end

  return Game.createTile(position, true)
end

local function ensureGround(position, groundId)
  local tile = ensureTile(position)
  if not tile:getGround() then
    tile:addItem(groundId, 1)
  end
  return tile
end

local function ensureItem(position, itemId, subType)
  local tile = ensureGround(position, config.groundId)
  local item = tile:getItemById(itemId)
  if item then
    return item
  end

  return tile:addItem(itemId, subType or 1)
end

local function fillRectangle(fromPos, toPos)
  for x = fromPos.x, toPos.x do
    for y = fromPos.y, toPos.y do
      ensureGround(Position(x, y, fromPos.z), config.groundId)
    end
  end
end

local function perimeterKey(position)
  return string.format('%d:%d:%d', position.x, position.y, position.z)
end

local function buildPerimeter(fromPos, toPos, openings)
  openings = openings or {}
  for x = fromPos.x, toPos.x do
    for y = fromPos.y, toPos.y do
      if x == fromPos.x or x == toPos.x or y == fromPos.y or y == toPos.y then
        local position = Position(x, y, fromPos.z)
        if not openings[perimeterKey(position)] then
          ensureItem(position, config.wallId, 1)
        end
      end
    end
  end
end

local function addHorizontalWall(fromX, toX, y, z)
  for x = fromX, toX do
    ensureItem(Position(x, y, z), config.wallId, 1)
  end
end

local function addVerticalWall(x, fromY, toY, z)
  for y = fromY, toY do
    ensureItem(Position(x, y, z), config.wallId, 1)
  end
end

local function getEarthNpcPosition()
  local earthTown = Town(config.earthTownId)
  if not earthTown then
    return nil
  end

  local templePos = earthTown:getTemplePosition()
  for _, offset in ipairs(config.earthNpcOffsets) do
    local candidate = offsetPosition(templePos, offset)
    local tile = Tile(candidate)
    local topCreature = tile and tile:getTopCreature() or nil
    if tile and tile:getGround() and not tile:hasProperty(CONST_PROP_BLOCKSOLID) and not topCreature then
      return candidate
    end
  end

  return templePos
end

local function ensureBudokaiMaster()
  local masterPosition = getEarthNpcPosition()
  if not masterPosition then
    print(string.format('[%s] Small City nao encontrada. NPC do Budokai nao criado.', config.name))
    return nil
  end

  local tile = Tile(masterPosition)
  local topCreature = tile and tile:getTopCreature() or nil
  if topCreature and topCreature:getName() == config.npcName then
    return topCreature
  end

  local npc = Game.createNpc(config.npcName, masterPosition, false, true)
  if npc then
    npc:setDirection(DIRECTION_WEST)
    npc:setMasterPos(masterPosition, 1, 1)
  end
  return npc
end

local function buildWaitingRoom()
  fillRectangle(config.waitingRoom.fromPos, config.waitingRoom.toPos)
  buildPerimeter(config.waitingRoom.fromPos, config.waitingRoom.toPos)

  addHorizontalWall(config.waitingRoom.fromPos.x + 2, config.waitingRoom.toPos.x - 2, config.waitingRoom.fromPos.y + 3, config.waitingRoom.fromPos.z)
  addHorizontalWall(config.waitingRoom.fromPos.x + 2, config.waitingRoom.toPos.x - 2, config.waitingRoom.toPos.y - 3, config.waitingRoom.fromPos.z)
  addVerticalWall(config.waitingRoom.fromPos.x + 3, config.waitingRoom.fromPos.y + 5, config.waitingRoom.toPos.y - 5, config.waitingRoom.fromPos.z)
  addVerticalWall(config.waitingRoom.toPos.x - 3, config.waitingRoom.fromPos.y + 5, config.waitingRoom.toPos.y - 5, config.waitingRoom.fromPos.z)
end

local function buildArena()
  fillRectangle(config.arena.fromPos, config.arena.toPos)
  buildPerimeter(config.arena.fromPos, config.arena.toPos)

  addHorizontalWall(config.arena.fromPos.x + 2, config.arena.toPos.x - 2, config.arena.fromPos.y + 2, config.arena.fromPos.z)
  addHorizontalWall(config.arena.fromPos.x + 2, config.arena.toPos.x - 2, config.arena.toPos.y - 2, config.arena.fromPos.z)
  addVerticalWall(config.arena.fromPos.x + 2, config.arena.fromPos.y + 4, config.arena.toPos.y - 4, config.arena.fromPos.z)
  addVerticalWall(config.arena.toPos.x - 2, config.arena.fromPos.y + 4, config.arena.toPos.y - 4, config.arena.fromPos.z)
end

function onStartup()
  buildWaitingRoom()
  buildArena()
  ensureBudokaiMaster()
  print(string.format('[%s] Arena fisica carregada com sala de espera, ring-out e mestre em Earth.', config.name))
  return true
end