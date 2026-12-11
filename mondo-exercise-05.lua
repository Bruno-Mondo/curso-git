local map = {
    {".", ".", "."},
    {".", ".", "."},
    {".", ".", "."},
}

local player = {
    name = "Mondo",
    posx = 2,
    posy = 2,
}

map[player.posy][player.posx] = "P"
print("First position:")
for y = 1, 3 do
    for x = 1, 3 do
        io.write(map[y][x])
    end
    io.write("\n")
end

local oldX = player.posx
local oldY = player.posy

player.posx = 1
player.posy = 3

map[oldY][oldX] = "."
map[player.posy][player.posx] = "P"
print("\nSecond position:")
for y = 1, 3 do
    for x = 1, 3 do
        io.write(map[y][x])
    end
    io.write("\n")
end
