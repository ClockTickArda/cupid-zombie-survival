local UI = {}
local Stamina = require("Modules.Stamina")
local HealthUI = require("Modules.HealthUI")
local UpgradeManager = require("Modules.UpgradeManager")

function UI:Draw()
  Stamina:Draw()
  HealthUI:Draw()
  UpgradeManager:Draw()
end

return UI