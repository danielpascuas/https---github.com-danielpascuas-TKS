<?php
require_once("../../config/conexion.php");

if (isset($_SESSION["usu_id"]) && $_SESSION["usu_rol"] === "admin") {
    // Aquí sigue tu HTML normal
?>
<!DOCTYPE html>
<html>
    <?php require_once("../mainhead/head.php");?>
    <title>Sistemas :: Responder Ticket</title>
</head>
<body class="with-side-menu">
<?php require_once("../mainheader/header.php");?>

    <div class="mobile-menu-left-overlay"></div>

    <?php require_once("../mainnav/nav.php");?>
    <div class="page-content">
        <div class="tbl-cell">
            <h3>Responder ticket</h3>
            <ol class="breadcrumb breadcrumb-simple">
                <li><a href="../home/index.php">Inicio</a></li>
                <li class="active">Responder ticket</li>
            </ol>
        </div>
        
        <div class="container-fluid">
            <div class="row">
                <div class="col-md-8">
                <?php
                // Capturar el id de la URL
                if (isset($_GET["id"])) {
                    $tick_id = intval($_GET["id"]);
                } else {
                    $tick_id = 0;
                }
                ?>
                <form id="respuesta_form">
                    <input type="hidden" name="tick_id" value="<?php echo $tick_id; ?>">

                     <!-- ID y datos del usuario que responde -->
                     <input type="hidden" id="usu_id" name="usu_id" value="<?php echo $_SESSION["usu_id"]; ?>">
                     <input type="hidden" name="action" value="add">

                     <input type="hidden" id="usu_mon" name="usu_mon" value="<?php echo $_SESSION["usu_mon"]; ?>">
                     <input type="hidden" name="action" value="add">

                     <input type="hidden" id="usu_ape" name="usu_ape" value="<?php echo $_SESSION["usu_ape"]; ?>">
                     <input type="hidden" name="action" value="add">

                    <div class="form-group">
                        <label for="respuesta">Escribe tu respuesta:</label>
                        <textarea id="respuesta" name="respuesta" class="form-control" rows="5" required>
                            
MODELO:
SERIE: </textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="estado">Cambiar estado del ticket:</label>
                        <select id="estado" name="estado" class="form-control" required>
                            <option value="Abierto">Abierto</option>
                            <option value="En Proceso">En Proceso</option>
                            <option value="Cerrado">Cerrado</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-success">Guardar</button>
                </form>
                </div>
            </div>
        </div>
    </div>
    <?php require_once("../mainjs/js.php");?>
    <script src="responderticket.js"></script>
</body>
</html>
<?php
} else {
    // Si no es admin o no está logueado, mostrar mensaje
    echo "<h2 style='color:red; text-align:center; margin-top:50px;'>⛔ Acceso denegado. Solo los administradores pueden responder tickets.</h2>";
}
?>