print("Digite Seu Nome:")
user = io.read()

print("Seja Bem Vindo! " .. user)

inventario = {
    {item = "Bread", qtd = 1, valor = 50},
    {item = "EspadaSimples", qtd = 1, valor = 300}
}

local PlayerLife = 100
local Coins = 0
local Stamina = 50

print()
print("Life: " .. PlayerLife)
print("Coins: " .. Coins)
print()

while true do
    print("Deseja Iniciar Sua Primeira Missao?")
    print("S/N")
    res = io.read()

    if res == "S" or res == "s" then 
        print()
        print("Voce Recebeu 50 Moedas Da Missao!")
        Coins = Coins + 50
        print()
        print("Life: " .. PlayerLife)
        print("Coins: " .. Coins)
        break
    elseif res == "N" or res == "n" then
        print()
        print("Life: " .. PlayerLife)
        print("Coins: " ..  Coins)
        print()
        break
    else
        print("Digite Apenas S/N")
    end
end

local function verificacaoCoins()
    if Coins >= 50 then
        return true
    else
        return false
    end
end

local inx 

for index, value in ipairs(inventario) do
    if verificacaoCoins() then
        print("Voce Pode Comprar a Katana")
        print("S/N")
        inx = io.read()
        if inx == "S" or inx == "s" then
            print("Voce Comprou a Katana!")
            table.insert(inventario, {item = "Katana", qtd = 1, valor = 50})
            break
        elseif inx == "N" or inx == "n" then
            print()
            print("Voce Não Comprou a Katana!")
            break
        else
            print()
            print("Apenas S/N")
        end
    end
end
