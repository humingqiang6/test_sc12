# Función Julia para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "La ecuación tiene infinitas soluciones (cualquier x es solución)"
        else
            return "La ecuación no tiene solución (contradicción)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplo: Resolver 2x + 4 = 0")
result = solve_linear_equation(2, 4)
println("Solución: x = ", result)

println("\nEjemplo: Resolver 0x + 5 = 0")
result = solve_linear_equation(0, 5)
println("Solución: ", result)

println("\nEjemplo: Resolver 3x - 6 = 0")
result = solve_linear_equation(3, -6)
println("Solución: x = ", result)