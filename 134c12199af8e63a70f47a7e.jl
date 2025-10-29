# Julia function to solve quadratic equations
function solve_quadratic(a, b, c)
    """
    Solves quadratic equation ax^2 + bx + c = 0
    Returns the roots of the equation
    """
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return (root,)
    else
        # Complex roots
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return (root1, root2)
    end
end

# Example usage:
println("Example: Solving x^2 - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)
println("Roots: ", roots)

println("\nExample: Solving x^2 - 2x + 1 = 0")
roots = solve_quadratic(1, -2, 1)
println("Roots: ", roots)

println("\nExample: Solving x^2 + 1 = 0")
roots = solve_quadratic(1, 0, 1)
println("Roots: ", roots)