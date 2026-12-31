local Stamina = {}

local MathM = require("Modules.Math")
local Character = require("Modules.Character")
local Offset2Pixel = MathM.Offset2Pixel

Stamina.Sprinting = false
Stamina.currentStamina = 100
Stamina.maxStamina = 100
Stamina.drainRate = 25
Stamina.regenRate = 15
Stamina.SpeedRate = 1.5

function Stamina:Update(dt)
  if Stamina.Sprinting and Stamina.currentStamina > 0 then -- Running state
    Stamina.currentStamina = math.max(0, Stamina.currentStamina - Stamina.drainRate * dt)
    Character.CharacterTable.characterXSpeed = Character.CharacterTable.baseXSpeed * Stamina.SpeedRate
    Character.CharacterTable.characterYSpeed = Character.CharacterTable.baseYSpeed * Stamina.SpeedRate

    if Stamina.currentStamina == 0 then
      Stamina.Sprinting = false
    end
  else
    -- When not running, stop runnning!1
    Character.CharacterTable.characterXSpeed = Character.CharacterTable.baseXSpeed
    Character.CharacterTable.characterYSpeed = Character.CharacterTable.baseYSpeed

    if Stamina.currentStamina < Stamina.maxStamina then
      Stamina.currentStamina = math.min(Stamina.maxStamina, Stamina.currentStamina + Stamina.regenRate * dt)
    end
  end
end

function Stamina:Draw()
  local x = Offset2Pixel("X", 0.025)
  local y = Offset2Pixel("Y", 0.9)
  local fullWidth = Offset2Pixel("X", 0.2)
  local height = Offset2Pixel("Y", 0.03)

  local fillWidth = fullWidth * (Stamina.currentStamina / Stamina.maxStamina)

  --Drawing the background first
  love.graphics.setColor(0.2, 0.2, 0.2)
  love.graphics.rectangle("fill", x, y, fullWidth, height)

  --"Then the bar"
  love.graphics.setColor(0.2, 0.6, 0.9)
  love.graphics.rectangle("fill", x, y, fillWidth, height)

  love.graphics.setColor(1, 1, 1)
end

return Stamina
