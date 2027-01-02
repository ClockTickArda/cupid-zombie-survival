local InputHandler = {}
local character = require("Modules.Character")
local Stamina = require("Modules.Stamina")
local Intro = require("Modules.Intro")
local Gun = require("Modules.Gun")
local UpgradeManager = require("Modules.UpgradeManager")

local CharacterTable = character.CharacterTable

function InputHandler:Update(dt)
  -- Intro devam ederken hareketi engelle
  if Intro.Playing == true then return end
  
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
  if love.mouse.isDown("1") then
    Gun.Shooting = true
  else
    Gun.Shooting = false
  end

  if love.keyboard.isDown("1") then
    UpgradeManager.SelectUpgrade(1)
  end
  if love.keyboard.isDown("2") then
    UpgradeManager.SelectUpgrade(2)
  end
  if love.keyboard.isDown("3") then
    UpgradeManager.SelectUpgrade(3)
  end

  -- Prevent character from going outside the screen
  local screenW, screenH = love.graphics.getDimensions()
  local margin = 15 --character radius

  CharacterTable.characterXPos = math.max(margin, math.min(screenW - margin, CharacterTable.characterXPos))
  CharacterTable.characterYPos = math.max(margin, math.min(screenH - margin, CharacterTable.characterYPos))
end

return InputHandler
