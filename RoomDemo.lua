-- Учебная симуляция на Lua. Работает в консоли, без Roblox и сети.
-- В начале запусти с true, затем попробуй заменить true на false.
local enabled = true
local pointsPerItem = 10

-- Порядок выдачи предметов отличается от порядка мест в комнате.
local inventory = {"Лампа", "Стул", "Стол"}
local places = {
    {name = "У окна", needs = "Стол"},
    {name = "У стены", needs = "Лампа"},
    {name = "Рядом со столом", needs = "Стул"}
}

-- Ищем свободное место, для которого подходит этот предмет.
local function findPlace(item)
    for _, place in ipairs(places) do
        if place.needs == item and not place.occupied then
            return place
        end
    end
end

local score = 0
if enabled then
    for _, item in ipairs(inventory) do
        local place = findPlace(item)
        if place then
            place.occupied = true
            score = score + pointsPerItem
            print(item .. " → " .. place.name .. " (+" .. pointsPerItem .. ")")
        else
            print("Нет свободного места для предмета «" .. item .. "»")
        end
    end
else
    print("Симуляция выключена")
end
print("Тестовые пряники за раунд: " .. score)
return score
