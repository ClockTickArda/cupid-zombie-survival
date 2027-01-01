local Zombie = {}
local Character = require("Modules.Character")
local Timer = require("Modules.Timer")

local zombieDeathSound = love.audio.newSource("sounds/zombieDeath.mp3", "static")
local zombieSound = love.audio.newSource("sounds/zombieSound.mp3", "static")
zombieDeathSound:setVolume(0.1)
zombieSound:setLooping(true)
zombieSound:setVolume(0.4)

local DB = {
  ["Zombie"] = {
    Health = 10,
    Speed = 100,
    Damage = 10,
  },
}

local ZombiesTable = {}

local function clearDamageDebounce()
  Character.CharacterTable.DamageDebounce = false
end

function Zombie:Spawn(zombieType)
  local zombieData = DB[zombieType]
  if zombieData ~= nil then
    local screenW, screenH = love.graphics.getDimensions() -- Screen width and height
    local offset = 50 -- How many distance from outside(50px)
    local side = math.random(1, 4) -- 1 UP 2 Down 3 Left 4 Right

    local randomXPos, randomYPos

    if side == 1 then -- Üstten
      randomXPos = math.random(0, screenW)
      randomYPos = -offset
    elseif side == 2 then -- Alttan
      randomXPos = math.random(0, screenW)
      randomYPos = screenH + offset
    elseif side == 3 then -- Soldan
      randomXPos = -offset
      randomYPos = math.random(0, screenH)
    else -- Sağdan
      randomXPos = screenW + offset
      randomYPos = math.random(0, screenH)
    end

    table.insert(ZombiesTable, {
      Health = zombieData.Health,
      Speed = zombieData.Speed,
      XPos = randomXPos,
      YPos = randomYPos,
      Damage = zombieData.Damage
    })
    zombieSound:play()
  end
end

function Zombie:Update(dt)
  local CharXPos = Character.CharacterTable.characterXPos
  local CharYPos = Character.CharacterTable.characterYPos
  for i, zombie in ipairs(ZombiesTable) do
    local distanceX = CharXPos - zombie.XPos
    local distanceY = CharYPos - zombie.YPos
    -- Pythagorean theorem
    local calculatedDistance = math.sqrt(distanceX * distanceX + distanceY * distanceY)
    --Zombie hit
    if calculatedDistance > 0 and calculatedDistance <= 15 and Character.CharacterTable.DamageDebounce == false then
      if Character.CharacterTable.Health > 0 and Character.CharacterTable.Health - zombie.Damage > 0 then
        Character.CharacterTable.DamageDebounce = true
        Character.CharacterTable.Health = Character.CharacterTable.Health - zombie.Damage
        Timer.wait(0.5, clearDamageDebounce)
      else
        print("Game over should be triggered.")
      end
    end

    if calculatedDistance > 0 then --Protect against overlap and division by zero.
      local directionX = distanceX / calculatedDistance
      local directionY = distanceY / calculatedDistance

      zombie.XPos = zombie.XPos + directionX * zombie.Speed * dt
      zombie.YPos = zombie.YPos + directionY * zombie.Speed * dt
    end
  end
end

function Zombie:Draw()
  for i, zombie in ipairs(ZombiesTable) do
    love.graphics.setColor(0.1,0.7,0.1)
    love.graphics.circle("fill", zombie.XPos, zombie.YPos, 15)
    love.graphics.setColor(1, 1, 1)
  end
end

return Zombie
