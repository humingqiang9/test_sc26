# Функция для решения квадратного уравнения ax^2 + bx + c = 0
function solve_quadratic(a::Real, b::Real, c::Real)
    if a == 0
        error("Уравнение не является квадратным (a = 0)")
    end
    
    # Вычисляем дискриминант
    D = b^2 - 4*a*c
    
    if D > 0
        # Два различных действительных корня
        x1 = (-b + sqrt(D)) / (2*a)
        x2 = (-b - sqrt(D)) / (2*a)
        return (x1, x2)
    elseif D == 0
        # Один действительный корень (кратный)
        x = -b / (2*a)
        return (x,)
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-D) / (2*a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Примеры использования
println("Пример 1: x^2 - 5x + 6 = 0")
roots1 = solve_quadratic(1, -5, 6)
println("Корни: ", roots1)

println("\nПример 2: x^2 + 4x + 4 = 0")
roots2 = solve_quadratic(1, 4, 4)
println("Корни: ", roots2)

println("\nПример 3: x^2 + 1 = 0")
roots3 = solve_quadratic(1, 0, 1)
println("Корни: ", roots3)
