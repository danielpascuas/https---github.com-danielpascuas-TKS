<?php
require_once("config/conexion.php");
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro de Usuario</title>
    <link rel="stylesheet" href="public/css/lib/bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="public/css/main.css">
</head>
<body>
<div class="page-center">
    <div class="page-center-in">
        <div class="container-fluid">
     <form class="sign-box" method="post" action="controller/guardardatausu.php" id="registro_form">
    
    <header class="sign-title">Registrarse</header>
<br>
    <div class="form-group row">
        <label for="documento" class="col-sm-2 form-control-label">Documento ID</label>
        <div class="col-sm-10">
            <input type="text" id="documento" name="documento" class="form-control" placeholder="Número de documento" required />
        </div>
    </div>

    <div class="form-group row">
        <label for="nombres" class="col-sm-2 form-control-label">Nombres</label>
        <div class="col-sm-10">
            <input type="text" id="nombres" name="nombres" class="form-control" placeholder="Nombres" required />
        </div>
    </div>

    <div class="form-group row">
        <label for="apellidos" class="col-sm-2 form-control-label">Apellidos</label>
        <div class="col-sm-10">
            <input type="text" id="apellidos" name="apellidos" class="form-control" placeholder="Apellidos" required />
        </div>
    </div>

    <div class="form-group row">
        <label for="correo" class="col-sm-2 form-control-label">Correo electrónico</label>
        <div class="col-sm-10">
            <input type="email" id="correo" name="correo" class="form-control" placeholder="Correo electrónico" required />
        </div>
    </div>

    <div class="form-group row">
        <label for="password" class="col-sm-2 form-control-label">Contraseña</label>
        <div class="col-sm-10">
            <input type="password" id="password" name="password" class="form-control" placeholder="Contraseña" required />
        </div>
    </div>

    <div class="form-group row">
        <label for="password_repeat" class="col-sm-2 form-control-label">Repetir contraseña</label>
        <div class="col-sm-10">
            <input type="password" id="password_repeat" name="password_repeat" class="form-control" placeholder="Repita la contraseña" required />
        </div>
    </div>

    <div class="form-group row">
        <div class="col-sm-10 offset-sm-2">
            <button type="submit" name="enviar" value="si" class="btn btn-rounded btn-success sign-up">Regístrate</button>
        </div>
    </div>

    <p class="sign-note text-center">¿Ya tienes cuenta? <a href="index.php">Acceder</a></p>
    </form>
        </div>
    </div>
</div>

<script src="public/js/lib/jquery/jquery.min.js"></script>
<script src="public/js/lib/bootstrap/bootstrap.min.js"></script>
<script>
document.getElementById('registro_form').addEventListener('submit', function(e) {
    const pass = document.getElementById('password').value;
    const repeat = document.getElementById('password_repeat').value;

    if (pass !== repeat) {
        e.preventDefault();
        alert('Las contraseñas no coinciden');
    }
});
</script>
</body>
</html>