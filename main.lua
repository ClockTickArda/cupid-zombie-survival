local loadedModules = {}

function love.load()
  print("[Loader]: FOREST SURVIVAL, by ClockTickArda!")
  print("[Loader]: Version: 0.1 Alpha")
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
  loadedModules.Character:Draw()
  loadedModules.UI:Draw()
end

function love.update(dt)
  loadedModules.InputHandler:Update(dt)
  loadedModules.Stamina:Update(dt)
end
