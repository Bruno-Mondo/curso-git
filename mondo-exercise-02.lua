local health = 100
local defense = 15
local dead = false

for i = 1, 5 do

    local attack = math.random(10, 30)
    local damage = math.max(0, attack - defense)

    if i == 1 then
        print(i .. "st attack: " .. attack)
    elseif i == 2 then
        print(i .. "nd attack: " .. attack)
    elseif i == 3 then
        print(i .. "rd attack: " .. attack)
    else
        print(i .. "th attack: " .. attack)
    end

    if attack > 20 then
        print("CRITICAL ATTACK!")
    end

    health = health - damage

    print("Damage taken: " .. damage)
    print("Health: " .. health)

    if health <= 0 then
        dead = true
        print("--------------------")
        print("Battle finished: player died!")
        break
    end

    print("--------------------")
end

if not dead then
    print("Battle finished: player survived!")
end
