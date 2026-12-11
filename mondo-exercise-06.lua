local users = {}

local function userValidate(name, age)
  if #name < 4 then
    return false, "Name must be at least 4 characters lenght!"
  end

  if age < 18 then
    return false, "User must be at least 18 years old!"
  end

  return true
end

local function addUser(name, age)
    local isValid, errorMessage = userValidate(name, age)

    if not isValid then
        print("Error to register " .. name .. ": " .. errorMessage)
        return
    end

    table.insert(users, {
        name = name,
        age = age
    })

    print("User " .. name .. " successfully registered!")
end

local function userList()
    print("\nUser list:")

    if #users == 0 then
        print("No registered users!\n")
        return
    end

    for i = 1, #users do
        print(i .. " - Name: " .. users[i].name .. " - Age: " .. users[i].age)
    end
end

local function removeUser(i)
    if i < 1 or i > #users then
        print("\nInvalid index! Try another one to remove a user.")
        return
    end

    local removedUser = users[i]

    table.remove(users, i)

    print("\nUser " .. removedUser.name .. " successfully removed!")
end

userList()

addUser("Bruno", 35)
addUser("Patrícia", 28)
addUser("Roberto", 44)
addUser("Carolina", 63)
addUser("Lua", 25)
addUser("Rogério", 12)
userList()

removeUser(6)
removeUser(3)
userList()
