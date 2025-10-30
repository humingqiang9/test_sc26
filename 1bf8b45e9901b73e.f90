! Função Fortran para calcular a raiz quadrada
function sqrt_fortran(x) result(raiz)
    implicit none
    real, intent(in) :: x
    real :: raiz
    integer :: i
    
    ! Calcula a raiz quadrada usando o método de Newton-Raphson
    if (x < 0.0) then
        print *, 'Erro: Raiz quadrada de número negativo não é definida para números reais'
        raiz = -1.0  ! Valor de erro
        return
    else if (x == 0.0) then
        raiz = 0.0
        return
    end if
    
    ! Estimativa inicial
    raiz = x / 2.0
    
    ! Iterações do método de Newton-Raphson
    do i = 1, 20  ! Limite de iterações para convergência
        if (abs(raiz*raiz - x) < 1.0e-7) exit  ! Critério de parada
        raiz = (raiz + x/raiz) / 2.0
    end do
end function sqrt_fortran

! Programa de exemplo para testar a função
program teste_sqrt
    implicit none
    real :: numero, resultado
    
    print *, 'Digite um número para calcular a raiz quadrada:'
    read *, numero
    
    resultado = sqrt_fortran(numero)
    
    if (resultado >= 0.0) then
        print *, 'A raiz quadrada de', numero, 'é:', resultado
    end if
end program teste_sqrt