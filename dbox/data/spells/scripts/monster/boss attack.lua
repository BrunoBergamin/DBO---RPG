-- Define the combat objects
local combat0_Brush = createCombatObject()
setCombatParam(combat0_Brush, COMBAT_PARAM_TYPE, COMBAT_NONE)
setCombatArea(combat0_Brush, createCombatArea({
	{1, 0, 0, 0, 0, 0, 1},
    {0, 1, 0, 1, 0, 1, 0},
    {0, 0, 1, 1, 1, 0, 0},
    {1, 1, 1, 2, 1, 1, 1},
    {0, 0, 1, 1, 1, 0, 0},
    {0, 1, 0, 1, 0, 1, 0},
    {1, 0, 0, 0, 0, 0, 1}
}))
combat0_Brush:setParameter(COMBAT_PARAM_EFFECT, 154)

local combat1_Brush = createCombatObject()
setCombatParam(combat1_Brush, COMBAT_PARAM_TYPE, COMBAT_NONE)
setCombatArea(combat1_Brush, createCombatArea({
    {1, 0, 0, 0, 0, 0, 1},
    {0, 1, 0, 1, 0, 1, 0},
    {0, 0, 1, 1, 1, 0, 0},
    {1, 1, 1, 2, 1, 1, 1},
    {0, 0, 1, 1, 1, 0, 0},
    {0, 1, 0, 1, 0, 1, 0},
    {1, 0, 0, 0, 0, 0, 1}
}))
combat1_Brush:setParameter(COMBAT_PARAM_EFFECT, 154)

local combat29_Brush = createCombatObject()
setCombatParam(combat29_Brush, COMBAT_PARAM_TYPE, COMBAT_NONE)
setCombatArea(combat29_Brush, createCombatArea({
    {1, 0, 0, 0, 0, 0, 1},
    {0, 1, 0, 1, 0, 1, 0},
    {0, 0, 1, 1, 1, 0, 0},
    {1, 1, 1, 2, 1, 1, 1},
    {0, 0, 1, 1, 1, 0, 0},
    {0, 1, 0, 1, 0, 1, 0},
    {1, 0, 0, 0, 0, 0, 1}
}))

local combat30_Brush_2 = createCombatObject()
setCombatParam(combat30_Brush_2, COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
setCombatArea(combat30_Brush_2, createCombatArea({
    {1, 0, 0, 0, 0, 0, 1},
    {0, 1, 0, 1, 0, 1, 0},
    {0, 0, 1, 1, 1, 0, 0},
    {1, 1, 1, 2, 1, 1, 1},
    {0, 0, 1, 1, 1, 0, 0},
    {0, 1, 0, 1, 0, 1, 0},
    {1, 0, 0, 0, 0, 0, 1}
}))
setCombatFormula(combat30_Brush_2, COMBAT_FORMULA_DAMAGE, -350000, -400000)
combat30_Brush_2:setParameter(COMBAT_PARAM_EFFECT, 10)

-- Define the RunPart function
local function RunPart(cid, c, var, dirList, dirEmitPos)
    if (isCreature(cid)) then
        doCombat(cid, c, var)
        if (dirList ~= nil) then
            local i = 2
            while (i < #dirList) do
                doSendDistanceShoot(cid, dirEmitPos, {x = dirList[i], y = dirList[i + 1], z = dirList[1]})
                i = i + 2
            end
        end
    end
end

-- Modify the onCastSpell function
function onCastSpell(creature, var)
    RunPart(creature:getId(), combat0_Brush, var)
    addEvent(RunPart, 0, creature:getId(), combat1_Brush, var)
    addEvent(RunPart, 0, creature:getId(), combat29_Brush, var)
    addEvent(RunPart, 2000, creature:getId(), combat30_Brush_2, var)
    return false
end
