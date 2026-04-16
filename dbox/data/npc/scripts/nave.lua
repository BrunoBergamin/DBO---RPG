local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local node1 = keywordHandler:addKeyword({'earth'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Terra, for 0 gold?'
})
node1:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 0,
	destination = Position(1344, 125, 15)
})
node1:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})



local node2 = keywordHandler:addKeyword({'namek planet'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Namek Planet, for 75 cents?'
})
node2:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 75,
	destination = Position(1367, 125, 15)
})
node2:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})



local node3 = keywordHandler:addKeyword({'sand city'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Sand City, free?'
})
node3:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 0,
	destination = Position(506, 990, 7)
})
node3:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})



local node4 = keywordHandler:addKeyword({'ruudo'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Ruudo Planet, for 2 Dollar?'
})
node4:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 200,
	destination = Position(1397, 126, 15)
})
node4:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})


local node5 = keywordHandler:addKeyword({'city 17'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to City 17, for 4 Dollar?'
})
node5:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 400,
	destination = Position(1348, 102, 15)
})
node5:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})



local node6 = keywordHandler:addKeyword({'old planet'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Old Planet, for 10 Dollar?'
})
node6:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 1000,
	destination = Position(1376, 100, 15)
})
node6:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})
npcHandler:addModule(FocusModule:new())




local node7 = keywordHandler:addKeyword({'ice planet'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Ice Planet, for 14 Dollar?'
})
node7:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 1400,
	destination = Position(1403, 101, 15)
})
node7:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})
npcHandler:addModule(FocusModule:new())




local node8 = keywordHandler:addKeyword({'zelta'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Ice Planet, for 25 Dollar?'
})
node8:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 2500,
	destination = Position(1319, 101, 15)
})
node8:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})
npcHandler:addModule(FocusModule:new())




local node9 = keywordHandler:addKeyword({'premia'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = 'Are you sure you want to go to Ice Planet, for 40 dollars?'
})
node9:addChildKeyword({'yes'}, StdModule.travel, {
	npcHandler = npcHandler,
	premium = false,
	cost = 4000,
	destination = Position(1319, 62, 15)
})
node9:addChildKeyword({'no'}, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	reset = true,
	text = 'Goodbye!, Talk to me again.'
})
npcHandler:addModule(FocusModule:new())

