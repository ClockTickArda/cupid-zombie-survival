local Character = {}

Character.CharacterTable = {
  characterXPos = 25,
  characterYPos = 25,
  characterXSpeed = 200,
  characterYSpeed = 150,
  baseXSpeed = 200,
  baseYSpeed = 150,
  Health = 100, --For now its just a variable.Nothing else.
}

function Character.Init()

end

function Character:Draw()
  love.graphics.setColor(0,0,0)
  love.graphics.circle("fill", Character.CharacterTable.characterXPos, Character.CharacterTable.characterYPos, 15)
  love.graphics.setColor(1,1,1)
  love.graphics.circle("fill", Character.CharacterTable.characterXPos, Character.CharacterTable.characterYPos, 12)
end

return Character
