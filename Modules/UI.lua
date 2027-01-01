local UI = {}
local Stamina = require("Modules.Stamina")
local HealthUI = require("Modules.HealthUI")

function UI:Draw()
  Stamina:Draw()
  HealthUI:Draw()
end

return UI