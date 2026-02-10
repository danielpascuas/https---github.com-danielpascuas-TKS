<?php
session_start();
require_once("../../config/conexion.php");
require_once("../../models/Usuario.php");

$usuario = new Usuario();
$msg = "";

// Seguridad: solo admin
if ($_SESSION["usu_rol"] !== "admin") {
    header("Location: ../../index.php?m=no_autorizado");
    exit();
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {

    // ============================
    //  CAMBIAR CONTRASEÑA
    // ============================
    if (!isset($_POST["accion"])) {

        $correo = trim($_POST["correo"]);
        $nueva_pass = $_POST["nueva_pass"];

        // Cambiar contraseña + fecha de modificación
        $cambiado = $usuario->cambiar_password_por_correo($correo, $nueva_pass);

        $msg = $cambiado > 0 
            ? "✅ Contraseña actualizada correctamente y fecha registrada para $correo."
            : "❌ No se encontró un usuario con ese correo.";
    }

    // ============================
    //  CAMBIAR ESTADO DEL ROL (1 o 0)
    // ============================
    if (isset($_POST["accion"]) && $_POST["accion"] === "estado_rol") {

        $correo = trim($_POST["correo"]);
        $estado = $_POST["nuevo_estado"]; // 1 o 0

        // Cambiar estado + fecha de modificación
        $cambiado = $usuario->cambiar_estado_rol($correo, $estado);

        $msg = $cambiado > 0
            ? "🔄 Estado actualizado correctamente a $estado y fecha registrada para $correo."
            : "❌ No se encontró un usuario con ese correo.";
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Administración de Usuarios</title>
    <link rel="stylesheet" href="../../public/css/lib/bootstrap/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">

    <h3>Administración de Usuarios</h3>

    <?php if (!empty($msg)) echo "<div class='alert alert-info'>$msg</div>"; ?>

    <!-- ===================== -->
    <!--    CAMBIAR PASSWORD   -->
    <!-- ===================== -->
    <h4>Cambiar Contraseña</h4>

    <form method="post">
        <div class="form-group">
            <label>Correo del Usuario</label>
            <input type="email" name="correo" class="form-control" placeholder="usuario@correo.com" required>
        </div>
        <div class="form-group">
            <label>Nueva Contraseña</label>
            <input type="text" name="nueva_pass" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-primary">Actualizar Contraseña</button>
    </form>

    <hr>

    <!-- ===================== -->
    <!-- CAMBIAR ESTADO DEL ROL-->
    <!-- ===================== -->
    <h4>Cambiar Estado</h4>

    <form method="post">
        <input type="hidden" name="accion" value="estado_rol">

        <div class="form-group">
            <label>Correo del Usuario</label>
            <input type="email" name="correo" class="form-control" required>
        </div>

        <div class="form-group">
            <label>Nuevo Estado</label>
            <select name="nuevo_estado" class="form-control">
                <option value="1">Activo</option>
                <option value="0">Inactivo</option>
            </select>
        </div>

        <button type="submit" class="btn btn-warning">Actualizar Estado</button>
        
    </form>
    <br>

     <a href="http://10.10.1.202/for/"><button type="submit" class="btn btn-warning">Lista de chequeo</butto></a>
     <a href="http://10.10.1.202/ver/"><button type="submit" class="btn btn-warning">Ver lista de chequeo</butto></a>
     <a href="http://10.10.1.202/inventario/"><button type="submit" class="btn btn-warning">inventario</butto></a>
     
     <a href="../home/index.php"><button type="submit" class="btn btn-warning">Salir</butto></a>
</div>
</body>
</html>
