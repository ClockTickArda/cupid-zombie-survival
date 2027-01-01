local WaveSystem = {}
local Intro = require("Modules.Intro")
local Zombie = require("Modules.Zombie")
local Timer = require("Modules.Timer")

WaveSystem.Configuration = {
  [1] = {
    ["Zombie"] = 5,
  }
}

local currentZombiesTable = {}
local currentWave = 0
local CurrentDrawable = nil

local waveSound = love.audio.newSource("sounds/WaveStart.mp3", "static")
waveSound:setVolume(0.1)
local waveFont = love.graphics.newFont(48)

WaveSystem.GameFinished = false

local function spawnZombie(zombieType, count)
  print("[Wave System]: Spawned ["..zombieType.."]")
  Zombie:Spawn(zombieType, count)
end

local function cleanTheLabel()
  CurrentDrawable = nil
end

local function spawnZombieLooper()
  local totalDelay = 0
  for zombieType, count in pairs(WaveSystem.Configuration[currentWave]) do
    for i=1, count do
      local pickRandomSpawnTime = math.random(30, 50) / 10 -- [1 to 2.5 seconds]
      totalDelay = totalDelay + pickRandomSpawnTime
      Timer.wait(totalDelay, function()
        spawnZombie(zombieType)
      end)
    end
  end
end

function WaveSystem.Init() --This init is also a loop.
 if Intro.Playing == true then
    Timer.wait(0.5, WaveSystem.Init)
    print("[Wave System]: Waiting for intro to finish..")
    return
  end
  --Oh boii now is the main wave handling!1
  --Hope it goes well(before coding the WaveSystem)
  --it is hard(after coding the WaveSystem)
  currentWave = currentWave + 1
  print("[Wave System]: Wave: "..currentWave.." starting.")
  CurrentDrawable = love.graphics.newTextBatch(waveFont, tostring("Wave "..currentWave))
  waveSound:play()
  Timer.wait(2, cleanTheLabel)
  Timer.wait(3, spawnZombieLooper)
end

function WaveSystem:Draw()
  if CurrentDrawable == nil then return end
  love.graphics.setColor(1, 0, 0)
  love.graphics.draw(CurrentDrawable, 330, 290)
  love.graphics.setColor(1, 1, 1)
end

return WaveSystem
