---@class Loader: WorldClass
Loader = class()
Loader.terrainScript = "$CONTENT_DATA/Scripts/thread.lua"

function Loader:server_onCellCreated(x,y)
    local tags = sm.cell.getTags(x,y)
    local results = sm.json.parseJsonString(tags[1])
--    print(results)
   sm.multilua.lut[self.data.key] = results
end

function Loader:server_onCellLoaded(x,y)
    local tags = sm.cell.getTags(x,y)
    local results = sm.json.parseJsonString(tags[1])
--    print(results, self.data)
    sm.multilua.lut[self.data.key] = results
end

-- 8x8 maximum of 64 threads
Loader.cellMinX = -4
Loader.cellMaxX = 3
Loader.cellMinY = -4
Loader.cellMaxY = 3