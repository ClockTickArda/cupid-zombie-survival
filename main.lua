local loadedModules = {}

function love.load()
  print("[Loader]: ZOMBIE SURVIVAL, by ClockTickArda!")
  print("[Loader]: Love y'all from [TR]")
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
  loadedModules.Intro:Draw()
  loadedModules.Character:Draw()
  loadedModules.UI:Draw() --i know that this will cause overlapping.But for intro.I need this.
end

function love.update(dt)
  loadedModules.InputHandler:Update(dt)
  loadedModules.Stamina:Update(dt)
  loadedModules.Intro:Update(dt)
end
