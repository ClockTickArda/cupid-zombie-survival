local WaveSystem = {}
local Intro = require("Modules.Intro")
local Zombie = require("Modules.Zombie")
local Timer = require("Modules.Timer")
local Main = require("main") --to access parent.
local Character = require("Modules.Character")
local UpgradeManager = require("Modules.UpgradeManager")
local cupid = require("cupid")

local win = false
local waveClearing = false

local WinFont = love.graphics.newFont(48)
local statsFont = love.graphics.newFont(26)
local WinLabel = love.graphics.newTextBatch(WinFont, "YOU WIN!")

local ScorePerKilledZombie = 10
local ScorePerSurvivedWave = 25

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
  [8] = {
    ["Zombie"] = 6,
    ["MiniZombie"] = 10,
    ["TankZombie"] = 1,
  },
  [9] = {
    ["SpeedyZombie"] = 6,
    ["BruiserZombie"] = 4,
    ["TankZombie"] = 2,
  },
  [10] = {
    ["GhostZombie"] = 6,
    ["FlashZombie"] = 6,
    ["BruiserZombie"] = 3,
  },
  [11] = {
    ["MiniZombie"] = 14,
    ["SlowZombie"] = 6,
    ["TankZombie"] = 2,
  },
  [12] = {
    ["GhostZombie"] = 8,
    ["SpeedyZombie"] = 8,
    ["BruiserZombie"] = 5,
  },
  [13] = {
    ["Zombie"] = 10,
    ["MiniZombie"] = 12,
    ["FlashZombie"] = 8,
    ["TankZombie"] = 3,
  },
  [14] = {
    ["GhostZombie"] = 10,
    ["BruiserZombie"] = 6,
    ["TankZombie"] = 4,
    ["FlashZombie"] = 8,
  },
  [15] = {
    ["BossZombie"] = 1,
    ["TankZombie"] = 2,
    ["GhostZombie"] = 6,
    ["MiniZombie"] = 10,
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
  Main.Score.KilledZombies = Main.Score.KilledZombies + 1
  if WaveSystem.TotalZombies <= 0 and not waveClearing then
    waveClearing = true
    if WaveSystem.Configuration[currentWave + 1] ~= nil then
      Main.Score.SurvivedWaves = currentWave
      if (currentWave + 1) % 3 == 0 then
        UpgradeManager.Open(function()
          WaveSystem.Init()
        end)
      else
        Timer.wait(2, WaveSystem.Init)
      end
      Character.CharacterTable.Health = 100
    else
      local currentScore = (Main.Score.KilledZombies * ScorePerKilledZombie) + (Main.Score.SurvivedWaves * ScorePerSurvivedWave)
      local oldHighscore = cupid.load("Highscore", 0)
      if currentScore > oldHighscore then
        isNewHighscore = true
        cupid.save("Highscore", currentScore)
      end
      win = true
    end
  end
end

function WaveSystem.Init() --This init is also a loop.
 if Intro.Playing == true then
    Timer.wait(0.5, WaveSystem.Init)
    return
  end
  waveClearing = false
  --Oh boii now is the main wave handling!1
  --Hope it goes well(before coding the WaveSystem)
  --it is hard(after coding the WaveSystem)
  currentWave = currentWave + 1
  CurrentDrawable = love.graphics.newTextBatch(waveFont, tostring("Wave "..currentWave))
  waveSound:play()
  Timer.wait(2, cleanTheLabel)
  Timer.wait(3, spawnZombieLooper)
end

function WaveSystem:Draw()
   if win == true then
    local loadHighscore = cupid.load("Highscore", 0)
    local screenW = love.graphics.getWidth()
    local currentScore = (Main.Score.KilledZombies * ScorePerKilledZombie) + (Main.Score.SurvivedWaves * ScorePerSurvivedWave)

    love.graphics.setColor(0,0,0)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(0,1,0)
    love.graphics.draw(WinLabel, 280, 100)
    love.graphics.setColor(1,1,1)
    love.graphics.setFont(statsFont)
    love.graphics.printf("Killed " .. Main.Score.KilledZombies .. " zombies | Points: " .. Main.Score.KilledZombies * ScorePerKilledZombie, 0, 225, screenW, "center")
    love.graphics.printf("Survived " .. Main.Score.SurvivedWaves .. " waves | Points: " .. Main.Score.SurvivedWaves * ScorePerSurvivedWave, 0, 275, screenW, "center")
    love.graphics.setColor(1, 1, 0) -- Dark green shadow
    love.graphics.printf("Total Score: "..currentScore, 2, 325, screenW, "center")
    if isNewHighscore then
      love.graphics.setColor(0, 1, 0)   -- Bright green main text
      love.graphics.printf("NEW HIGHSCORE!!!", 0, 380, screenW, "center")
      love.graphics.printf("NEW HIGHSCORE!!!", 0, 381, screenW, "center")
    end
    love.graphics.setColor(0, 0.3, 0) -- Dark green shadow
    love.graphics.printf("Congrats!", 2, 452, screenW, "center")
    love.graphics.setColor(0, 1, 0)   -- Bright green main text
    love.graphics.printf("Congrats!", 0, 450, screenW, "center")
    love.graphics.setColor(1,1,1)
    return
  end
  if CurrentDrawable == nil then return end
  love.graphics.setColor(1, 0, 0)
  love.graphics.draw(CurrentDrawable, 330, 290)
  love.graphics.setColor(1, 1, 1)
end

return WaveSystem
