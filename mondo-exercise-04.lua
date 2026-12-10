local list = { 16, 04, 1991, 10, 05}
print("Primeiro número: " .. list[1])
print("Último número: " .. list[5])
print("")

list[2] = 72
list[4] = 99

table.insert(list, 85)

print("Valores da lista com as alterações e inserção: ")
for _, value in pairs(list) do
  print(value)
end
print("")

local number = 144
table.insert(list, number)

local number = 12

print("Valor da variável alterado: " .. number)
print("")
print("Valor da variável aplicado na tabela não sofre alteração: ")
for _, value in pairs(list) do
  print(value)
end
