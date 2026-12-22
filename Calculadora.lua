-- Aqui Estamos Fazendo uma calculadora Basica
-- 1 primeiro vamos criar uma função main que ira receber e armazenar os numeros e os sinais de operação
-- 2 vamos criar os valores usando o io.read
-- 3 antes de terminar a função vamos printar a calculadora e os valores e o sinal
-- 4 vamos criar uma segunda função para fazer as operações matematicas e retornar os valores
-- Dica: para operadores usamos o '+' e para tudo funcionar chamamos a função main que armazenou tudo

local io = require("io")

function main()
    print("Seja Bem Vindo a Calculadora")
    print("Escolha Seu Primeiro Numero:")
    valor1 = io.read()
    print("Escolha o Operador: \n (+) (-) (*) (/)")
    operador = io.read()
    print("Escolha Seu Segundo Numero:")
    valor2 = io.read()

    print(calculadora(valor1, operador, valor2))
end

function calculadora(v1, operador, v2)
    if operador == '+' then
        return v1 + v2
    elseif operador == '-' then
        return v1 - v2
    elseif operador == '*' then
        return v1 * v2
    elseif operador == '/' then
        return v1 / v2
    end
end

main()
