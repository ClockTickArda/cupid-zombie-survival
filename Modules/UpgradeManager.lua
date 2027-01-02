local UpgradeManager = {}

local character = require("Modules.Character")

local onCompleteCallback = nil
local IsOpen = false

local selectionFont = love.graphics.newFont(26)
local upgradeFont = love.graphics.newFont(48)
local UpgradeLabel = love.graphics.newTextBatch(upgradeFont, "Select an Upgrade")

function UpgradeManager.Open(callback)
  IsOpen = true
  onCompleteCallback = callback
end

function UpgradeManager.SelectUpgrade(choice)
  if IsOpen == false then return end
  -- Select the upgrade option, 1 - Gun Damage 2 - Gun Fire Speed 3 - Character Speed
  IsOpen = false

  if choice == 1 then
    local gun = require("Modules.Gun")
    gun.GunCooldown = gun.GunCooldown * 0.65 -- %35 daha hızlı ateş eder
  end
  if choice == 2 then
    local gun = require("Modules.Gun")
    gun.GunDamage = gun.GunDamage * 1.25 -- %25 daha fazla hasar verir
  end
  if choice == 3 then
  character.CharacterTable.baseXSpeed = character.CharacterTable.baseXSpeed * 1.25
  character.CharacterTable.baseYSpeed = character.CharacterTable.baseYSpeed * 1.25
  end
  if onCompleteCallback then
    local cb = onCompleteCallback
    onCompleteCallback = nil
    cb() --start WaveSystem.Init
  end
end

function UpgradeManager:Draw()
  if IsOpen == false then return end
  local screenW = love.graphics.getWidth()

  love.graphics.setColor(0,0,0)
  love.graphics.rectangle("fill", 0, 0, 800, 600)
  love.graphics.setColor(0, 1, 0)
  love.graphics.draw(UpgradeLabel, 205, 150)
  love.graphics.setColor(1,1,1)
  love.graphics.setFont(selectionFont)
  love.graphics.printf("Press 1, 2 or 3", 0, 220, screenW, "center")
  love.graphics.setColor(1,1,0)
  love.graphics.printf("1 - Fire Rate(Gun Shoots 35% faster)", 0, 320, screenW, "center")
  love.graphics.setColor(1,0,0)
  love.graphics.printf("2 - Bullet Damage(Gun deals 25% more damage)", 0, 360, screenW, "center")
  love.graphics.setColor(0,1,1)
  love.graphics.printf("3 - Character Speed(Character runs 25% faster)", 0, 400, screenW, "center")
  love.graphics.setColor(1,1,1)
end

return UpgradeManager
