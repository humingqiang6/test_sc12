-- Tabela Lua com métodos e metatable
local minha_tabela = {
    valor = 10,
    nome = "exemplo"
}

-- Métodos da tabela
function minha_tabela:get_valor()
    return self.valor
end

function minha_tabela:set_valor(novo_valor)
    self.valor = novo_valor
end

function minha_tabela:descricao()
    return "Tabela com valor: " .. self.valor .. " e nome: " .. self.nome
end

-- Metatable com métodos especiais
local meta = {
    -- Método chamado quando tentamos acessar uma chave que não existe
    __index = function(table, key)
        return "Chave '" .. key .. "' não encontrada!"
    end,
    
    -- Método chamado quando somamos duas tabelas
    __add = function(t1, t2)
        local novo_valor = t1.valor + t2.valor
        local novo_nome = t1.nome .. "_" .. t2.nome
        return {
            valor = novo_valor,
            nome = novo_nome,
            get_valor = function(self) return self.valor end,
            set_valor = function(self, novo_valor) self.valor = novo_valor end,
            descricao = function(self) return "Tabela com valor: " .. self.valor .. " e nome: " .. self.nome end
        }
    end,
    
    -- Método chamado quando multiplicamos uma tabela por um número
    __mul = function(t, n)
        local novo_valor = t.valor * n
        return {
            valor = novo_valor,
            nome = t.nome,
            get_valor = function(self) return self.valor end,
            set_valor = function(self, novo_valor) self.valor = novo_valor end,
            descricao = function(self) return "Tabela com valor: " .. self.valor .. " e nome: " .. self.nome end
        }
    end,
    
    -- Método chamado quando convertemos a tabela para string
    __tostring = function(t)
        return t:descricao()
    end
}

-- Associar a metatable à tabela
setmetatable(minha_tabela, meta)

-- Exemplo de uso
print("Valor inicial:", minha_tabela:get_valor())
print("Descrição:", minha_tabela:descricao())

-- Testar a metatable
minha_tabela.nova_chave = "teste"
print("Acessando chave existente:", minha_tabela.nova_chave)
print("Acessando chave inexistente:", minha_tabela.chave_inexistente)

-- Testar operação de soma
local outra_tabela = { valor = 5, nome = "outra" }
setmetatable(outra_tabela, meta)
local soma = minha_tabela + outra_tabela
print("Resultado da soma:", soma)

-- Testar operação de multiplicação
local mult = minha_tabela * 3
print("Resultado da multiplicação:", mult)

return minha_tabela