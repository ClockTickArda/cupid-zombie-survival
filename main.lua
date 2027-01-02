local main = {}
local loadedModules = {}
local cupid = require("cupid")

main.GameOver = false
main.Score = {
  ["KilledZombies"] = 0,
  ["SurvivedWaves"] = 0,
}
local ScorePerKilledZombie = 10
local ScorePerSurvivedWave = 25
local savedScore = false
local isNewHighscore = false

local gameOverFont = love.graphics.newFont(48)
local statsFont = love.graphics.newFont(26)
local GameOverLabel = love.graphics.newTextBatch(gameOverFont, "GAME OVER")

local function drawGameOver()
  local loadHighscore = cupid.load("Highscore", 0)
  local screenW = love.graphics.getWidth()
  local currentScore = (main.Score.KilledZombies * ScorePerKilledZombie) + (main.Score.SurvivedWaves * ScorePerSurvivedWave)

  if not savedScore then
    savedScore = true
    local oldHighscore = tonumber(cupid.load("Highscore", 1)) or 0
    if currentScore > oldHighscore then
      isNewHighscore = true
      cupid.save("Highscore", currentScore)
    end
  end
  love.graphics.setColor(0,0,0)
  love.graphics.rectangle("fill", 0, 0, 800, 600)
  love.graphics.setColor(1,0,0)
  love.graphics.draw(GameOverLabel, 260, 100)
  love.graphics.setColor(1,1,1)
  love.graphics.setFont(statsFont)
  love.graphics.printf("Killed " .. main.Score.KilledZombies .. " zombies | Points: " .. main.Score.KilledZombies * ScorePerKilledZombie, 0, 225, screenW, "center")
  love.graphics.printf("Survived " .. main.Score.SurvivedWaves .. " waves | Points: " .. main.Score.SurvivedWaves * ScorePerSurvivedWave, 0, 275, screenW, "center")
  love.graphics.setColor(1, 1, 0) -- Dark green shadow
  love.graphics.printf("Total Score: "..currentScore, 2, 325, screenW, "center")
  if isNewHighscore then
    love.graphics.setColor(0, 1, 0)   -- Bright green main text
    love.graphics.printf("NEW HIGHSCORE!!!", 0, 380, screenW, "center")
    love.graphics.printf("NEW HIGHSCORE!!!", 0, 381, screenW, "center")
  end
  love.graphics.setColor(0, 0.3, 0) -- Dark green shadow
  love.graphics.printf("Restart the game to try again!", 2, 452, screenW, "center")
  love.graphics.setColor(0, 1, 0)   -- Bright green main text
  love.graphics.printf("Restart the game to try again!", 0, 450, screenW, "center")
  love.graphics.setColor(1,1,1)
end

function love.load()
print([[
      .--------.
    .'    12    '.
   /  11      1   \
  |  10    |    2  | CLOCK TICK ARDA
  | 9      +---  3 | Coding since 2021
  |  8          4  | Never give up on life!
   \  7       5   /
    '.    6     .'
      '--------'
]])
  print("[Loader]: ZOMBIE SURVIVAL, by ClockTickArda!")
  print("[Loader]: Love y'all from [Turkiye] 👊")
  print("[Loader]: Loading modules")
  print("----------------------------")

  local ModulesToBeLoaded = love.filesystem.getDirectoryItems("Modules")

  for i, filename in ipairs(ModulesToBeLoaded) do
    if filename:sub(-4) == ".lua" then
      local moduleName = filename:sub(1, -5) --Delete the .lua string.
      local loadedM = require("Modules." .. moduleName)
      loadedModules[moduleName] = loadedM
      print("[Loader]: Loaded [" .. moduleName .. "]")
    end
  end

  print("----------------------------")
  print("[Loader]: Initializing modules")
  print("----------------------------")

  for moduleName, mod in pairs(loadedModules) do
    if type(mod.Init) == "function" then
      mod:Init()
      print("[Loader]: Initialized [" .. moduleName .. "]")
    end
  end

  print("[Loader]: All good!")
end

function love.draw()
  loadedModules.BackgroundManager:Draw()
  if main.GameOver == true then drawGameOver() return end
  loadedModules.Intro:Draw()
  loadedModules.Zombie:Draw()
  loadedModules.Character:Draw()
  loadedModules.Gun:Draw()
  loadedModules.UI:Draw()
  loadedModules.WaveSystem:Draw()
end

function love.update(dt)
  cupid.update(dt)
  if main.GameOver == true then drawGameOver() return end
  loadedModules.InputHandler:Update(dt)
  loadedModules.Timer:Update(dt)
  loadedModules.Stamina:Update(dt)
  loadedModules.Intro:Update(dt)
  loadedModules.Zombie:Update(dt)
  loadedModules.Gun:Update(dt)
end

return main
