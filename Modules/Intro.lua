local Intro = {}
local Character = require("Modules.Character")

Intro.Playing = false --To skip intro.Write false, otherwise, true
local IntroBackgroundSprite = nil
local CharacterBubbleSprite = nil
local runningSound
local yellSound

function Intro.Init()
  if Intro.Playing == false then
    print("[INTRO]: Skipped intro!")
    return
  end
  print("[INTRO]: Intro starting..")
  IntroBackgroundSprite = love.graphics.newImage("sprites/IntroBackground.png")
  CharacterBubbleSprite = love.graphics.newImage("sprites/IntroCharacterBubble.png")
  runningSound = love.audio.newSource("sounds/runningInGrass.mp3", "static")
  yellSound = love.audio.newSource("sounds/characterBubbleSpeech.mp3", "static")
  runningSound:setLooping(true)
  runningSound:setVolume(0.7)
  yellSound:setVolume(0.6)
  runningSound:play()
  yellSound:play()
  Character.CharacterTable.characterXPos = 837
  Character.CharacterTable.characterYPos = 440
  print("[INTRO]: Intro playing..")
end

function Intro:Draw()
  if Intro.Playing == false then return end
  love.graphics.draw(IntroBackgroundSprite, 0, 0)
  love.graphics.draw(CharacterBubbleSprite, Character.CharacterTable.characterXPos - 45 + math.random(1, 5), Character.CharacterTable.characterYPos -250 + math.random(10, 20))
  love.graphics.setColor(0.1,0.7,0.1)
  love.graphics.circle("fill", Character.CharacterTable.characterXPos + 300 , Character.CharacterTable.characterYPos, 15)
  love.graphics.setColor(1, 1, 1)
end

function Intro:Update(dt)
  if Intro.Playing == false then return end
  Character.CharacterTable.characterXPos = Character.CharacterTable.characterXPos - Character.CharacterTable.characterXSpeed * dt
  if Character.CharacterTable.characterXPos < -450 then --Character reached the end of the screen.Stop the intro.
    Intro.Playing = false
    yellSound:stop()
    runningSound:stop()
    Character.CharacterTable.characterXPos = 800
    Character.CharacterTable.characterYPos = 400
    print("[INTRO]: Intro completed.")
    return
  end
end

return Intro
