local WaveSystem = {}
local Intro = require("Modules.Intro")
local Zombie = require("Modules.Zombie")
local Timer = require("Modules.Timer")
local Main = require("main") --to access parent.
local Character = require("Modules.Character")

WaveSystem.Configuration = {
  [1] = {
    ["Zombie"] = 5,
  },
  [2] = {
    ["Zombie"] = 5,
    ["SpeedyZombie"] = 5,
  },
  [3] = {
    ["Zombie"] = 6,
    ["SlowZombie"] = 4,
  },
  [4] = {
    ["Zombie"] = 5,
    ["SpeedyZombie"] = 5,
    ["SlowZombie"] = 4,
  },
  [5] = {
    ["Zombie"] = 6,
    ["FlashZombie"] = 4,
  },
  [6] = {
    ["SpeedyZombie"] = 6,
    ["SlowZombie"] = 5,
    ["FlashZombie"] = 4,
  },
  [7] = {
    ["Zombie"] = 8,
    ["SpeedyZombie"] = 8,
    ["SlowZombie"] = 6,
    ["FlashZombie"] = 6,
  },
}

local currentZombiesTable = {}
local currentWave = 0
local CurrentDrawable = nil

local waveSound = love.audio.newSource("sounds/WaveStart.mp3", "static")
waveSound:setVolume(0.1)
local waveFont = love.graphics.newFont(48)

WaveSystem.TotalZombies = 0

local function spawnZombie(zombieType, count)
  print("[Wave System]: Spawned ["..zombieType.."]")
  Zombie:Spawn(zombieType, count)
end

local function cleanTheLabel()
  CurrentDrawable = nil
end

local function spawnZombieLooper()
  local totalDelay = 0
  WaveSystem.TotalZombies = 0
  for zombieType, count in pairs(WaveSystem.Configuration[currentWave]) do
    for i=1, count do
      local pickRandomSpawnTime = math.random(5, 10) / 10 -- [0.5 to 1 seconds]
      totalDelay = totalDelay + pickRandomSpawnTime
      WaveSystem.TotalZombies = WaveSystem.TotalZombies + 1
      Timer.wait(totalDelay, function()
        spawnZombie(zombieType)
      end)
    end
  end
end

function WaveSystem:ZombieKilled()
  WaveSystem.TotalZombies = WaveSystem.TotalZombies - 1
  print("[Wave System]: Remaining zombies: " .. WaveSystem.TotalZombies)
  Main.Score.KilledZombies = Main.Score.KilledZombies + 1
  if WaveSystem.TotalZombies <= 0 then
    if WaveSystem.Configuration[currentWave + 1] ~= nil then
      Main.Score.SurvivedWaves = currentWave
      print("[Wave System]: Wave cleared! Next wave in 2 seconds...")
      Character.CharacterTable.Health = 100
      Timer.wait(2, WaveSystem.Init)
    else
      print("[Wave System]: All waves cleared! You win!")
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
