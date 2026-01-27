-- Función para calcular el volumen de una esfera
-- V = (4/3) * π * r³

function calcular_volumen_esfera(radio)
    local pi = math.pi
    local volumen = (4/3) * pi * (radio ^ 3)
    return volumen
end

-- Ejemplo de uso
local radio = 5
local resultado = calcular_volumen_esfera(radio)
print("El volumen de la esfera con radio " .. radio .. " es: " .. resultado)
