program leer_guardar_aleatorio
    implicit none
    character(len=100) :: linea
    character(len=20) :: nombre_salida
    integer :: i, unidad_entrada, unidad_salida
    real :: semilla
    integer, allocatable :: semilla_clock(:)
    
    ! Obtener una semilla basada en el reloj del sistema
    integer :: valor_reloj
    call random_seed(size=i)
    allocate(semilla_clock(i))
    call system_clock(count=valor_reloj)
    semilla_clock = valor_reloj
    call random_seed(put=semilla_clock)
    deallocate(semilla_clock)
    
    ! Generar un nombre de archivo aleatorio
    call random_number(semilla)
    write(nombre_salida, '(A,I0,A)') 'salida_', int(semilla*1000000), '.txt'
    
    ! Abrir archivo de entrada
    open(newunit=unidad_entrada, file='datos_entrada.txt', status='old', action='read')
    
    ! Abrir archivo de salida con nombre aleatorio
    open(newunit=unidad_salida, file=trim(nombre_salida), status='new', action='write')
    
    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(unidad_entrada, '(A)', end=10) linea
        write(unidad_salida, '(A)') trim(linea)
    end do
    
10  continue
    
    ! Cerrar archivos
    close(unidad_entrada)
    close(unidad_salida)
    
    print *, 'Datos leídos de: datos_entrada.txt'
    print *, 'Datos guardados en: ', trim(nombre_salida)
    
end program leer_guardar_aleatorio