local Stamina = {}

-- Dependencies
local MathM = require("Modules.Math")
local Character = require("Modules.Character")
local Intro = require("Modules.Intro")
local Offset2Pixel = MathM.Offset2Pixel

-- Stamina state and configuration
Stamina.Sprinting = false
Stamina.currentStamina = 100
Stamina.maxStamina = 100
Stamina.drainRate = 25   -- Stamina drained per second while sprinting
Stamina.regenRate = 15   -- Stamina recovered per second while not sprinting
Stamina.SpeedRate = 1.5  -- Speed multiplier applied when sprinting

function Stamina:Update(dt)
  if Stamina.Sprinting and Stamina.currentStamina > 0 then
    -- Drain stamina over time and clamp at 0
    Stamina.currentStamina = math.max(0, Stamina.currentStamina - Stamina.drainRate * dt)

    -- Apply sprint speed multiplier based on base speed
    Character.CharacterTable.characterXSpeed = Character.CharacterTable.baseXSpeed * Stamina.SpeedRate
    Character.CharacterTable.characterYSpeed = Character.CharacterTable.baseYSpeed * Stamina.SpeedRate

    -- Stop sprinting automatically if stamina runs out
    if Stamina.currentStamina == 0 then
      Stamina.Sprinting = false
    end
  else
    -- Restore base movement speed when not sprinting
    Character.CharacterTable.characterXSpeed = Character.CharacterTable.baseXSpeed
    Character.CharacterTable.characterYSpeed = Character.CharacterTable.baseYSpeed

    -- Regenerate stamina over time and clamp at maxStamina
    if Stamina.currentStamina < Stamina.maxStamina then
      Stamina.currentStamina = math.min(Stamina.maxStamina, Stamina.currentStamina + Stamina.regenRate * dt)
    end
  end
end

function Stamina:Draw()
  if Intro.Playing == true then return end
  -- Convert relative screen offsets to pixel coordinates
  local x = Offset2Pixel("X", 0.025)
  local y = Offset2Pixel("Y", 0.9)
  local fullWidth = Offset2Pixel("X", 0.2)
  local height = Offset2Pixel("Y", 0.03)

  -- Calculate filled bar width based on remaining stamina ratio
  local fillWidth = fullWidth * (Stamina.currentStamina / Stamina.maxStamina)

  -- Draw the background bar first
  love.graphics.setColor(0.2, 0.2, 0.2)
  love.graphics.rectangle("fill", x, y, fullWidth, height)

  -- Draw the current stamina bar on top
  love.graphics.setColor(0.2, 0.6, 0.9)
  love.graphics.rectangle("fill", x, y, fillWidth, height)

  -- Reset draw color to white so subsequent elements aren't tinted
  love.graphics.setColor(1, 1, 1)
end

return Stamina