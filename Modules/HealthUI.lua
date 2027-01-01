local HealthUI = {}

local MathM = require("Modules.Math")
local Character = require("Modules.Character")
local Intro = require("Modules.Intro")
local Offset2Pixel = MathM.Offset2Pixel

function HealthUI.Draw()
  if Intro.Playing == true then return end
  -- Convert relative screen offsets to pixel coordinates
  local x = Offset2Pixel("X", 0.025)
  local y = Offset2Pixel("Y", 0.83)
  local fullWidth = Offset2Pixel("X", 0.2)
  local height = Offset2Pixel("Y", 0.03)

  -- Calculate filled bar width based on remaining Health ratio
  local healthRatio = math.max(0, Character.CharacterTable.Health / 100)
  local fillWidth = fullWidth * healthRatio
  -- Draw the background bar first
  love.graphics.setColor(0.2, 0.2, 0.2)
  love.graphics.rectangle("fill", x, y, fullWidth, height)

  -- Draw the current Health bar on top
  love.graphics.setColor(0.2, 0.9, 0.2)
  love.graphics.rectangle("fill", x, y, fillWidth, height)

  -- Reset draw color to white so subsequent elements aren't tinted
  love.graphics.setColor(1, 1, 1)
end

return HealthUI
