local Gun = {}
local Character = require("Modules.Character")

local GunSpeed = 800
local GunCooldown = 0.5
local cooldownTimer = 0

local Bullets = {}

Gun.Shooting = false

function Gun:Shoot()
  local charX = Character.CharacterTable.characterXPos
  local charY = Character.CharacterTable.characterYPos
  local mouseX, mouseY = love.mouse.getPosition()

  --WHOS ATAN2!?
  local angle = math.atan2(mouseY - charY, mouseX - charX)

  local muzzleOffset = 39
  local startX = charX + math.cos(angle) * muzzleOffset
  local startY = charY + math.sin(angle) * muzzleOffset
  --Y is found by using sin and x is found by cos.

  table.insert(Bullets, {
    XPos = startX,
    YPos = startY,
    dirX = math.cos(angle), --Direction X
    dirY = math.sin(angle), --Direction Y
    radius = 5
  })
end

function Gun:Draw()
  local characterTable = Character.CharacterTable

  local charX = characterTable.characterXPos
  local charY = characterTable.characterYPos
  local mouseX, mouseY = love.mouse.getPosition()

  --Im having a hard time trying to understand WHY is this working(not as a bad code.But like how the hell these functions work 😭)
  --Whos atan2 LOL
  local angle = math.atan2(mouseY - charY, mouseX - charX)
  love.graphics.push() --Save the drawing options.
  love.graphics.translate(charX, charY) --Put drawing center to player.
  love.graphics.rotate(angle) --Rotate to mouse

  love.graphics.setColor(0.2,0.2,0.2)
  love.graphics.rectangle("fill", 15, -4, 24, 8) --15PX left from player center
  love.graphics.pop() --reset the drawing options for next drawing.

  --Bullet rendering.
  love.graphics.setColor(1,1,0)
  for _, bullet in ipairs(Bullets) do
    love.graphics.circle("fill", bullet.XPos, bullet.YPos, bullet.radius)
  end
  love.graphics.setColor(1,1,1)
end

--Bullet rendering.
function Gun:Update(dt)
  if cooldownTimer > 0 then
    cooldownTimer = cooldownTimer - dt
  end

  if Gun.Shooting == true and cooldownTimer <= 0 then
    Gun:Shoot()
    cooldownTimer = GunCooldown
    local shootSound = love.audio.newSource("sounds/gunShoot.mp3", "static")
    shootSound:setVolume(0.3)
    shootSound:play()
  end

  local screenWidth, screenHeight = love.graphics.getDimensions()
  for i= #Bullets, 1, -1 do
    local bullet = Bullets[i]
    bullet.XPos = bullet.XPos + bullet.dirX * GunSpeed * dt
    bullet.YPos = bullet.YPos + bullet.dirY * GunSpeed * dt

    --delete after leaving the screen.
    if bullet.XPos < -20 or bullet.XPos > screenWidth + 20 or bullet.YPos < -20 or bullet.YPos > screenHeight + 20 then
      table.remove(Bullets, i)
    end
  end
end

return Gun
