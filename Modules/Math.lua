local Math = {}

function Math.Offset2Pixel(direction, offset)
  local GetScreenWidth = love.graphics.getWidth()
  local GetScreenHeight = love.graphics.getHeight()
  
  if not direction or not offset then return end
  direction = string.upper(direction)
  if direction == "X" then
    return GetScreenWidth * offset
  end
  if direction == "Y" then
    return GetScreenHeight * offset
  end

  return 0
end

return Math