-- Core API functions implemented in Lua
dofile('data/lib/core/core.lua')

-- Compatibility library for our old Lua API
dofile('data/lib/compat/compat.lua')

-- Dbo X functions
dofile('data/lib/dbox/reborn.lua')
dofile('data/lib/dbox/newfunctions.lua')

-- json
dofile('data/lib/core/json.lua')

-- Debugging helper function for Lua developers
dofile('data/lib/debugging/dump.lua')
dofile('data/lib/debugging/lua_version.lua')
