local Character = {}

Character.CharacterTable = {
  characterXPos = 25,
  characterYPos = 25,
  characterXSpeed = 200,
  characterYSpeed = 150,
  baseXSpeed = 200,
  baseYSpeed = 150,
}

function Character.Init()
  
end

function Character:Draw()
  love.graphics.circle("fill", Character.CharacterTable.characterXPos, Character.CharacterTable.characterYPos, 15)
end

return Character
