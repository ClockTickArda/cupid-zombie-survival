local loadedModules = {}
local cupid = require("cupid")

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
  loadedModules.Intro:Draw()
  loadedModules.Zombie:Draw()
  loadedModules.Character:Draw()
  loadedModules.Gun:Draw()
  loadedModules.UI:Draw()
  loadedModules.WaveSystem:Draw()
end

function love.update(dt)
  cupid.update(dt)
  loadedModules.InputHandler:Update(dt)
  loadedModules.Timer:Update(dt)
  loadedModules.Stamina:Update(dt)
  loadedModules.Intro:Update(dt)
  loadedModules.Zombie:Update(dt)
  loadedModules.Gun:Update(dt)
end