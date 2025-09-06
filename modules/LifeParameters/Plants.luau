local module = {}
local PlantStorage = require("@Storage/Plants")
local GameInfo = require("@Storage/GameInfo")

local function GetID()
    local charset = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    local length = 32
    
    local id = {}
    for i = 1, length do
        local rand = math.random(1, #charset)
        id[i] = string.sub(charset, rand, rand)
    end

    return table.concat(id) .. "-" .. tostring(os.clock() * 1e6)
end


function module.new(Plant)
    local self = {}
    Plant = Plant or {}

    self.Height = Plant.Height or 5
    self.Weight = Plant.Weight or 2.5
    self.Parts = Plant.Parts or {}
    self.ReproductionRate = Plant.ReproductionRate or 1
    self.Sunlight = Plant.Sunlight or 1
    self.HasBark = Plant.HasBark or false

    GameInfo.GlobalFood += 0.01

    self.ID = GetID()

    function self:Next()
        
    end


    local MT = {}

    self = setmetatable(self, MT)

    PlantStorage[self.ID] = self

    return self
end

return module