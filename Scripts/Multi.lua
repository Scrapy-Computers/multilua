sm.multilua = {
    createThreadedEnv = function (script, workData, maxThreads)
        local workingThreads = maxThreads or sm.multilua.availableThreads
        if workingThreads > sm.multilua.availableThreads then
            workingThreads = sm.multilua.availableThreads
        end

        local key = tostring(sm.uuid.generateRandom())
        local Loader = sm.world.createWorld("$CONTENT_b1442a40-8a35-4b8b-a840-2bf1a3f245e0/Scripts/Loader.lua","Loader", {
            luaScript=script,
            data = workData,
            key = key
        }, workingThreads)

        return {
            pokeThreads = function ()
                for i = 1, workingThreads, 1 do
                    local suc = Loader:loadCell(-4+(i%8), -4+math.floor(i/8), sm.player.getAllPlayers()[1])
                    -- print("Poked ", i ,suc)
                end
            end,
            pokeThread = function ()
                    Loader:loadCell(0,0, sm.player.getAllPlayers()[1])
            end,
            getThreadResults = function ()
                return sm.multilua.lut[key]
            end,
            destroy = function ()
                Loader:destroy()
            end,
            invoke = function (script)
                Loader:setTerrainScriptData({
                    luaScript=script,
                })
            end
        }
    end,
    lut = {},
    availableThreads = 4
}

