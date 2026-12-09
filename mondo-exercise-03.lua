while true do
    print("Digite um email:")
    local email = io.read()

    local lowerEmail = string.lower(email)
    local displayedEmail = string.gsub(lowerEmail, "%s+", "")
    local at = string.find(displayedEmail, "@")

    if at then
        local user = string.sub(displayedEmail, 1, at - 1)
        local emailDomain = string.sub(displayedEmail, at + 1)

        if user ~= "" and emailDomain ~= "" then
            print("")
            print("Email válido!")
            print("Usuário: " .. user)
            print("Domínio: " .. emailDomain)
            print("Email de usuário: " .. displayedEmail)
        else
            print("")
            print("Email inválido!")
        end
    else
        print("")
        print("Email inválido!")
    end

    print("")
end
