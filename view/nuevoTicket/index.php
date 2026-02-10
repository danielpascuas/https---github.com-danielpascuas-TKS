<?php
require_once("../../config/conexion.php");
if(isset($_SESSION["usu_id"])){
?>
<!DOCTYPE html>
<html>
<?php require_once("../mainhead/head.php"); ?>
<title>Sistemas :: Nuevo Ticket</title>
</head>
<body class="with-side-menu">
<?php require_once("../mainheader/header.php"); ?>

<div class="mobile-menu-left-overlay"></div>
<?php require_once("../mainnav/nav.php"); ?>

<div class="page-content">
    <div class="container-fluid">
    <?php if (isset($_GET['msg']) && $_GET['msg'] == 'ok' && isset($_GET['ticket_id'])): ?>
              <div class="alert alert-success">
            ✅ Ticket creado con éxito. Número de ticket: <strong>#<?php echo $_GET['ticket_id']; ?></strong>
         </div>
    <?php endif; ?>
        <header class="section-header">
            <div class="tbl">
                <div class="tbl-row">
                    <div class="tbl-cell">
                        <h3>Nuevo Ticket</h3>
                        <ol class="breadcrumb breadcrumb-simple">
                            <li><a href="../home/index.php">Inicio</a></li>
                            <li class="active">Nuevo Ticket</li>
                        </ol>
                    </div>
                </div>
            </div>
        </header>
        <form method="post" action="../controlador/ticketController.php" id="ticket_form">
            <input type="hidden" id="usu_id" name="usu_id" value="<?php echo $_SESSION["usu_id"]; ?>">
            <input type="hidden" name="action" value="add">

            <input type="hidden" id="usu_mon" name="usu_mon" value="<?php echo $_SESSION["usu_mon"]; ?>">
            <input type="hidden" name="action" value="add">

            <input type="hidden" id="usu_ape" name="usu_ape" value="<?php echo $_SESSION["usu_ape"]; ?>">
            <input type="hidden" name="action" value="add">

            <!-- Categoría -->
            <div class="form-group row">
                <label for="cat_id" class="col-sm-2 form-control-label">Servicio o ufun</label>
                <div class="col-sm-10">
                    <select id="cat_id" name="cat_id" class="form-control">
                    <option></option>                 
                        <option>Administración</option>
                        <option>Almacén</option>
                        <option>Archivo</option>
                        <option>Biomédicos</option>
                        <option>Cirugía</option>
                        <option>Citas</option>
                        <option>Consulta externa</option>
                        <option>Contratación</option>
                        <option>Farmacia</option>
                        <option>Facturación armado de cuentas</option>
                        <option>Facturación cirugía</option>
                        <option>Facturación consulta externa</option>
                        <option>Facturación glosas</option>
                        <option>Facturación hospitalización</option>
                        <option>Facturación hospitalización ginecopediátrica</option>
                        <option>Facturación imágenes</option>
                        <option>Facturación laboratorio</option>
                        <option>Facturación UCI</option>
                        <option>Facturación UMI</option>
                        <option>Facturación Unidad renal</option>
                        <option>Facturación urgencias</option>
                        <option>Hospitalización</option>
                        <option>Hospitalización ginecopediátrica</option>
                        <option>HEMODINAMIAR</option>
                        <option>Imágenes</option>
                        <option>Laboratorio</option>
                        <option>Mantenimiento</option>
                        <option>Observación</option>
                        <option>Reanimación</option>
                        <option>Recuperación</option>
                        <option>Sistemas</option>
                        <option>UCI</option>
                        <option>UCIN</option>
                        <option>UMI</option>
                        <option>Unidad mental</option>
                        <option>Unidad respiratoria</option>
                        <option>Unidad Renal</option>
                        <option>Urgencias</option>
                    </select>
                </div>
            </div>
            <!-- Tipo de equipo -->
            <div class="form-group row">
                <label for="tick_titulo" class="col-sm-2 form-control-label">Tipo de equipo</label>
                <div class="col-sm-10">
                    <select id="tick_titulo" name="tick_titulo" class="form-control">
                        <option></option>
                        <option>Computador</option>
                        <option>Escáner</option>
                        <option>Impresora</option>
                        <option>Teléfono</option>
                        <option>Prosoft</option>
                        <option>Otros</option>
                        <option>Red</option>
                    </select>
                </div>
            </div>

            <!-- Descripción -->
            <div class="form-group row">
                <label for="tick_descrip" class="col-sm-2 form-control-label">Problema o falla</label>
                <div class="col-sm-10">
                    <textarea id="tick_descrip" name="tick_descrip" rows="4" class="form-control" placeholder="Describa el problema"></textarea>
                </div>
            </div>

            <div>
                <button type="submit" class="btn btn-rounded btn-inline btn-primary">Guardar</button>
            </div>
        </form>
    </div>
</div>

<?php require_once("../mainjs/js.php"); ?>
<script type="text/javascript" src="../assets/js/nuevoticket.js"></script>
</body>
</html>
<?php
} else {
    header("Location:".conectar::ruta()."index.php");
}
?>
