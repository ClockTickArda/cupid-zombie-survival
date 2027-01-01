local BackgroundManager = {}
local Intro = require("Modules.Intro")

local backgroundSprite

function BackgroundManager.Init()
  backgroundSprite = love.graphics.newImage("sprites/GameBackground.png")
end

function BackgroundManager:Draw()
  if Intro.Playing == true then return end
  love.graphics.draw(backgroundSprite,0,0)
end

return BackgroundManager