<?php
require_once("../config/conexion.php");
require_once("../models/usuarioconet.php");

if (isset($_POST["enviar"]) && $_POST["enviar"] == "si") {

    $documento = trim($_POST["documento"]);
    $nombres = trim($_POST["nombres"]);
    $apellidos = trim($_POST["apellidos"]);
    $correo = trim($_POST["correo"]);
    $password = trim($_POST["password"]);
    $password_repeat = trim($_POST["password_repeat"]);

    if ($password !== $password_repeat) {
        die("Error: Las contraseñas no coinciden");
    }

    $usuario = new Usuario();
    $resultado = $usuario->registrar($documento, $nombres, $apellidos, $correo, $password);

    if ($resultado === false) {
        // Si ya existe documento o correo
        die("Error: El documento o correo ya están registrados");
    } else {
        header("Location: ../index.php");
    }
}
?>
