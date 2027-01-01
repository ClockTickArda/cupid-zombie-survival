local InputHandler = {}
local character = require("Modules.Character")
local Stamina = require("Modules.Stamina")
local Intro = require("Modules.Intro")

local CharacterTable = character.CharacterTable

--A little fix required:Make the character not leave the screen.
function InputHandler:Update(dt)
  --Character input handling section

  if Intro.Playing == true then return end --Character move protection while being in intro.
  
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