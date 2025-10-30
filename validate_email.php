<?php
/**
 * Función para validar un correo electrónico
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usamos la función filter_var de PHP para validar el correo
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso
$email = "ejemplo@dominio.com";
if (validarEmail($email)) {
    echo "El correo $email es válido.\n";
} else {
    echo "El correo $email no es válido.\n";
}
?>