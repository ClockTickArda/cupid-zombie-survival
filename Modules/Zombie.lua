local Zombie = {}
local Character = require("Modules.Character")
local Timer = require("Modules.Timer")
local Main = require("main")

local DB = {
  ["Zombie"] = {
    Health = 10,
    Speed = 100,
    Damage = 10,
    Radius = 15,
    Color = {0.1, 0.7, 0.1}, -- Green
  },
  ["SpeedyZombie"] = {
    Health = 5,
    Speed = 180,
    Damage = 5,
    Radius = 15,
    Color = {0.1, 0.1, 0.7}, -- Blue
  },
  ["SlowZombie"] = {
    Health = 20,
    Speed = 60,
    Damage = 20,
    Radius = 15,
    Color = {0.1, 0.4, 0.1}, -- Dark green
  },
  ["FlashZombie"] = {
    Health = 5,
    Speed = 240,
    Damage = 10,
    Radius = 10,
    Color = {1, 1, 0}, -- Bright yellow
  },

  -- Yeni eklenenler:
  ["TankZombie"] = {
    Health = 60,
    Speed = 45,
    Damage = 30,
    Radius = 24,
    Color = {0.4, 0.4, 0.45}, -- Gray
  },
  ["MiniZombie"] = {
    Health = 3,
    Speed = 160,
    Damage = 5,
    Radius = 8,
    Color = {0.6, 0.9, 0.2}, -- Lime
  },
  ["BruiserZombie"] = {
    Health = 30,
    Speed = 95,
    Damage = 25,
    Radius = 18,
    Color = {0.8, 0.2, 0.2}, -- Red
  },
  ["GhostZombie"] = {
    Health = 15,
    Speed = 135,
    Damage = 15,
    Radius = 14,
    Color = {0.6, 0.3, 0.8}, -- Purple
  },
  ["BossZombie"] = {
    Health = 200,
    Speed = 55,
    Damage = 40,
    Radius = 35,
    Color = {0.5, 0.0, 0.0}, -- Dark red
  },
}

Zombie.ZombiesTable = {}

local function clearDamageDebounce()
  Character.CharacterTable.DamageDebounce = false
end

function Zombie:Spawn(zombieType)
  local zombieData = DB[zombieType]
  if zombieData ~= nil then
    local zombieSound = love.audio.newSource("sounds/zombieSound.mp3", "static")
    zombieSound:setLooping(true)
    zombieSound:setVolume(0.4)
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

    table.insert(Zombie.ZombiesTable, {
      Health = zombieData.Health,
      Speed = zombieData.Speed,
      XPos = randomXPos,
      YPos = randomYPos,
      Damage = zombieData.Damage,
      idleSound = zombieSound,
      Color = zombieData.Color,
      Radius = zombieData.Radius,
    })
    zombieSound:play()
  end
end

function Zombie:Update(dt)
  local CharXPos = Character.CharacterTable.characterXPos
  local CharYPos = Character.CharacterTable.characterYPos
  for i, zombie in ipairs(Zombie.ZombiesTable) do
    local distanceX = CharXPos - zombie.XPos
    local distanceY = CharYPos - zombie.YPos
    -- Pythagorean theorem
    local calculatedDistance = math.sqrt(distanceX * distanceX + distanceY * distanceY)
    --Zombie hit
    if calculatedDistance > 0 and calculatedDistance <= zombie.Radius + 1 and Character.CharacterTable.DamageDebounce == false then
      if Character.CharacterTable.Health > 0 and Character.CharacterTable.Health - zombie.Damage > 0 then
        Character.CharacterTable.DamageDebounce = true
        Character.CharacterTable.Health = Character.CharacterTable.Health - zombie.Damage
        Timer.wait(0.5, clearDamageDebounce)
      else
        if Main.GameOver ~= true then
          Main.GameOver = true
        end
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
  for i, zombie in ipairs(Zombie.ZombiesTable) do
    love.graphics.setColor(zombie.Color)
    love.graphics.circle("fill", zombie.XPos, zombie.YPos, zombie.Radius)
    love.graphics.setColor(1, 1, 1)
  end
end

return Zombie
