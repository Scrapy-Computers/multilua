# MultiLua a ScrapMechanic LuaMultithreading Proof of Concept
This library is not meant to be used for production mods yet due to being unfinished/a proof of concept that was thrown together in 4 hours.

## API
The lib table:

### sm.multilua
```lua
sm.multilua = {
    createThreadedEnv(script, data, threadLimit), --Used to create a multithreaded enviorment
    availableThreads = 4 -- The amount of usable threads assigned to sm (currently hardcoded to 4 by the lib but does not limit the amount of threads)
}
```
### sm.multilua.createThreadedEnv
```lua
env = sm.multilua.createThreadedEnv([[ print("Hello from thread", threadID) ]], {}, nil)
```
Params: 
- Script - `string` - The string containing lua code to run
- Data - `?any` - Gets passed to the thead under global of workData (Optional)
- Thread Limit - `?number` - The maximum amount of threads to run a script. (Optional) - (Defaults to `availableThreads`)

Returns: 
- env - `ThreadedEnv` - The Env Wrapper for the Threads

### ThreadedEnv
This the the ENV wrapper that manages Threads
```lua
{
    pokeThreads(), --This function pokes all threads.
    pokeThread(), --This function pokes a random thread.
    getThreadResults(), --Returns results from all threads indexed by: thread<X> Example: thead1, thead2, thread3, thread4
    destroy() --Destroys the ThreadedEnv

    --W.I.P:
    invoke(script) --This is a future function meant to add the ability to run lua multiple times in a single env.
}
```
## Examples
### Suming a big array
main.lua
```lua
local data = {}
for i = 1, 20000 do
    data[i] = math.random(1, 10)
end

local env = sm.multilua.createThreadedEnv(theadedScript, data)
--Wait however many ticks since we are limited to sm callbacks
env:pokeThread() --Poke a random thread to recieve data from shared thread memory
--Wait a tick or 2 for results to update
local totalSum = 0
for thread, result in pairs(env:getThreadResults()) do
    totalSum = totalSum+result
end
```
threadedScript (string)
```lua
local chunkSize = #workData/workThreads
local sum = 0

for i = 1+( chunkSize*(threadID-1) ), chunkSize, 1 do
    sum = sum + workData[i]
end

return sum
```

## How to use
1. Add the lib as a dependency in your custom game's description.json
```json
{
     "fileId" : 3702217107,
     "localId" : "b1442a40-8a35-4b8b-a840-2bf1a3f245e0",
     "name" : "MultiLua"
}
```
2. Dofile the lib in your lua script
```lua
dofile "$CONTENT_b1442a40-8a35-4b8b-a840-2bf1a3f245e0/Scripts/Multi.lua"
```
3. Enjoy!
