<?php
/**
 * Función para validar un correo electrónico
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Primero, verificar que el correo no esté vacío
    if (empty($email)) {
        return false;
    }
    
    // Usar la función filter_var de PHP para validar el formato del correo
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// echo validarEmail('ejemplo@dominio.com') ? 'Válido' : 'Inválido';
?>