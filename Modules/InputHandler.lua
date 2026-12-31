local InputHandler = {}
local character = require("Modules.Character")
local Stamina = require("Modules.Stamina")

local CharacterTable = character.CharacterTable

function InputHandler:Update(dt)
  --Character input handling section
  if love.keyboard.isDown("w") then
    CharacterTable.characterYPos = CharacterTable.characterYPos - CharacterTable.characterYSpeed * dt
  end
  if love.keyboard.isDown("a") then
    CharacterTable.characterXPos = CharacterTable.characterXPos - CharacterTable.characterXSpeed * dt
  end
  if love.keyboard.isDown("s") then
    CharacterTable.characterYPos = CharacterTable.characterYPos + CharacterTable.characterYSpeed * dt
  end
  if love.keyboard.isDown("d") then
    CharacterTable.characterXPos = CharacterTable.characterXPos + CharacterTable.characterXSpeed * dt
  end
  if love.keyboard.isDown("lshift") then
    Stamina.Sprinting = true
  else
    Stamina.Sprinting = false
  end
end

return InputHandler