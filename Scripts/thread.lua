dofile "$CONTENT_DATA/Scripts/lua-in-lua/lua/main.lua"
dofile "$CONTENT_DATA/Scripts/unsafe_env.lua"

local debug = false
local theadID = 0

function Init()
    local lastID = sm.terrainGeneration.getTempData("theadCount")
    if not lastID then
        lastID = theadID
    end
    theadID = lastID+1
    sm.terrainGeneration.setTempData("theadCount", theadID)
    _ = debug and print("Created thread:", theadID)
end

function Create( _, _, _, _, workThreads, data)
    if theadID>workThreads then return end
     _ = debug and print(("Thread%i recieved: "):format(theadID), data)
    unsafe_env.threadID = theadID+0 --Recreate number for sandboxing
    unsafe_env.workThreads = workThreads
    unsafe_env.workData = data.data
    local result = lua_in_lua:run( data.luaScript, unsafe_env )
    _ = debug and print("Thread returned: ", result)
    sm.terrainGeneration.setTempData("theadResult"..tostring(theadID), result)
end

function Load()
     _ = debug and print("Thread got poked")
	return sm.terrainGeneration.getTempData("theadResult"..tostring(i)) ~= nil
end

function GetTagsForCell( cellX, cellY )
    local results = {}

    for i = 1, sm.terrainGeneration.getTempData("theadCount"), 1 do
        results["thread"..tostring(i)] = sm.terrainGeneration.getTempData("theadResult"..tostring(i))
    end

	return {sm.json.writeJsonString(results)}
end