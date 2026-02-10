<?php
require_once("../../config/conexion.php");
if(isset($_SESSION["usu_id"])){
?>
<!DOCTYPE html>
<html>
<?php require_once("../mainhead/head.php");?>
<link rel="stylesheet" href="../../view/consultarticket/css/estilos.css">
<title>Sistemas :: Consultar Ticket</title>
</head>
<body class="with-side-menu">

<?php require_once("../mainheader/header.php");?>
<div class="mobile-menu-left-overlay"></div>
<?php require_once("../mainnav/nav.php");?>

<div class="page-content">
    <div class="container-fluid">
        <header class="section-header">
            <div class="tbl">
                <div class="tbl-row">
                    <div class="tbl-cell">
                        <h3>Consultar ticket</h3>
                        <ol class="breadcrumb breadcrumb-simple">
                            <li><a href="../home/index.php">Inicio</a></li>
                            <li class="active">Consultar ticket</li>
                        </ol>
                    </div>
                </div>
            </div>
        </header>

        <section class="card">
            <div class="card-block">
                <table id="ticket_data" class="table table-bordered table-striped">
                    <thead>
                        <tr>
                            <th>Ticket</th>
                            <th>Servicio</th>
                            <th>Tipo de equipo</th>
                            <th>Descripción</th>
                            <th>Fecha</th>
                            <th>Estado</th>
                            <th>Encuesta de satisfacción</th>
                            <th>Acción</th>                           
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Aquí se cargan los tickets con AJAX -->
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</div>

<?php require_once("../mainjs/js.php");?>
<script src="../../view/consultarticket/consultarticket.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<!-- Modal para responder ticket -->
<div class="modal fade" id="modalRespuesta" tabindex="-1" role="dialog">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Responder Ticket</h5>
        <button type="button" class="close" data-dismiss="modal">&times;</button>
      </div>
      <div class="modal-body">
        <form id="form_respuesta">
          <input type="hidden" name="tick_id" id="tick_id">
          <div class="form-group">
            <label>Respuesta</label>
            <textarea class="form-control" name="tick_respuesta" id="tick_respuesta" rows="2"></textarea>
            <label>Estado</label>
            <select id="estado" name="estado" class="form-control">
                    <option>Abierto</option>
                    <option>En proceso</option>
                    <option>Cerrado</option>
            </select>       
          </div>
          <button type="submit" class="btn btn-success">Guardar Respuesta</button>
        </form>
      </div>
    </div>
  </div>
</div>

</body>
</html>
<?php
} else {
    header("Location:".Conectar::ruta()."index.php");
}
?>