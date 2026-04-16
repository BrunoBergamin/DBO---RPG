local titleFont = "lucida-11px-rounded"

local playerTitles = {
    ["Isac"] = { title = "GameMaster", color = "#d9026d" },
}

local bossMonsters = {
    "Pharaoh",
    "Ieti Congelado",
    "Dragao de Fogo",
    "Yamcha Super",
}

local subBossMonsters = {
    "Ieti Chefe",
    "Aranha Mestre",
    "Rei Mumia",
}

function isBossMonster(name, monsterList)
    for _, bossName in pairs(monsterList) do
        if name == bossName then
            return true
        end
    end
    return false
end

function init()
    connect(Creature, {
        onAppear = updateTitle,
    })
end

function terminate()
    disconnect(Creature, {
        onAppear = updateTitle,
    })
end

function updateTitle(creature)
    local name = creature:getName()
    if creature:isPlayer() then
        if playerTitles[name] then
            creature:setTitle(playerTitles[name].title, titleFont, playerTitles[name].color)
        end
    elseif isBossMonster(name, bossMonsters) then
        creature:setTitle("Chefe", titleFont, "#7703fc")
    elseif isBossMonster(name, subBossMonsters) then
        creature:setTitle("Sub-Chefe", titleFont, "#eb4034")
    end
end