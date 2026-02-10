<?php
require_once("config/conexion.php");

if (isset($_POST["enviar"]) && $_POST["enviar"] == "si") {
    require_once("models/usuario.php");
    $usuario = new usuario();
    $usuario->login();
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no">
    <meta http-equiv="x-ua-compatible" content="ie=edge">
    <title>Login | StartUI</title>

    <!-- Favicons -->
    <link rel="icon" href="img/favicon.png" type="image/png">
    <link rel="shortcut icon" href="img/favicon.ico">

    <!-- CSS -->
    <link rel="stylesheet" href="public/css/separate/pages/login.min.css">
    <link rel="stylesheet" href="public/css/lib/font-awesome/font-awesome.min.css">
    <link rel="stylesheet" href="public/css/lib/bootstrap/bootstrap.min.css">
    <link rel="stylesheet" href="public/css/main.css">
</head>
<body>
<div class="page-center">
    <div class="page-center-in">
        <div class="container-fluid">
            <form class="sign-box" action="" method="post" id="login_form">
                <div class="sign-avatar">
                    <img src="public/img/avatar-sign.png" alt="Avatar">
                </div>
                <header class="sign-title">Acceso</header>

                <?php
   if (isset($_GET['m'])) {
   switch ($_GET['m']) {
    case "1":
     ?>
        <div class="alert alert-danger" role="alert">
            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                <span aria-hidden="true">&times;</span>
            </button>
            <div class="d-flex align-items-center justify-content-start">
                <i class="icon ion-ios-close alert-icon tx-32 mg-t-5 mg-xs-t-0"></i>
                <span>El Usuario y/o Contraseña son incorrectos.</span>
            </div>
        </div>
<?php
        break;
                        case "2":
                            ?>
                            <div class="alert alert-warning" role="alert">
                                <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                    <span aria-hidden="true">&times;</span>
                                </button>
                                <div class="d-flex align-items-center justify-content-start">
                                    <i class="icon ion-ios-alert alert-icon tx-32 mg-t-5 mg-xs-t-0"></i>
                                    <span>los campos estan vacios.</span>
                                </div>
                            </div>
                            <?php
                            break;
                    }
                }
                ?>

                <div class="form-group">
                    <input type="text" id="usu_correo" name="usu_correo" class="form-control" placeholder="E-Mail"/>
                </div>
                <div class="form-group">
                    <input type="password" id="usu_pass" name="usu_pass" class="form-control" placeholder="Contraseña"/>
                </div>
                
                <input type="hidden" name="enviar" class="form-control" value="si">
                <button type="submit" class="btn btn-rounded">Acceder</button>
                <p class="sign-note">Eres nuevo en nuestro sitio web? <a href="sign-up.php">Regístrate</a></p>
            </form>
        </div>
    </div>
</div>
<script src="public/js/lib/jquery/jquery.min.js"></script>
<script src="public/js/lib/tether/tether.min.js"></script>
<script src="public/js/lib/bootstrap/bootstrap.min.js"></script>
<script src="public/js/plugins.js"></script>
<script  type="text/javascript"src="public/js/lib/match-height/jquery.matchHeight.min.js"></script>
<script>
    $(function () {
        $('.page-center').matchHeight({
            target: $('html')
        });

        $(window).resize(function () {
            setTimeout(function () {
                $('.page-center').matchHeight({remove: true});
                $('.page-center').matchHeight({
                    target: $('html')
                });
            }, 100);
        });
    });
</script>
<script src="public/js/app.js"></script>
</body>
</html>