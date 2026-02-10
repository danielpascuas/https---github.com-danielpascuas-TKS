<?php
require_once("../../config/conexion.php");
if(isset($_SESSION["usu_id"])){
?>
<!DOCTYPE html>
<html>
	<?php require_once("../mainhead/head.php");?>
	<title>Inicio</>::home</title>
</head>
<body class="with-side-menu">
<?php require_once("../mainheader/header.php");?>
	<div class="mobile-menu-left-overlay"></div>
	<?php require_once("../mainnav/nav.php");?>
	<div class="page-content">
		<div class="container-fluid">
		Inicio.
		</div><!--.container-fluid-->
		<div class="container mt-4">
    <br><br><br>
    <h1>Tutorial de como crear un tiket</h1>
    <br>
    <iframe width="560" height="315" src="../../public/video/tutorial.mp4" title="video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
<br>
  <!-- ==================== BLOQUE 1: GENERAL ==================== -->
  <h1>Indicadores generales</h1>
  <br>
  <div class="row mb-4">
    <div class="col-md-3">
      <div class="card bg-danger text-white p-3">
        <h5>Abiertos</h5>
        <h2 id="abiertos_general">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-warning text-white p-3">
        <h5>En proceso</h5>
        <h2 id="proceso_general">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-success text-white p-3">
        <h5>Cerrados</h5>
        <h2 id="cerrados_general">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-primary text-white p-3">
        <h5>Total</h5>
        <h2 id="total_general">0</h2>
      </div>
    </div>
  </div>
<br><br>
  <!-- ==================== BLOQUE 2: FILTRADO ==================== -->
  <h1>Indicadores por mes y año</h1>
  <br>

  <div class="row mb-3">
    <div class="col-md-3">
      <label for="mes" class="form-label">Mes:</label>
      <select id="mes" class="form-control">
        <option value="">Seleccionar mes</option>
        <option value="01">Enero</option>
        <option value="02">Febrero</option>
        <option value="03">Marzo</option>
        <option value="04">Abril</option>
        <option value="05">Mayo</option>
        <option value="06">Junio</option>
        <option value="07">Julio</option>
        <option value="08">Agosto</option>
        <option value="09">Septiembre</option>
        <option value="10">Octubre</option>
        <option value="11">Noviembre</option>
        <option value="12">Diciembre</option>
      </select>
    </div>
    <div class="col-md-3">
      <label for="anio" class="form-label">Año:</label>
      <select id="anio" class="form-control">
        <option value="">Seleccionar año</option>
        <?php
          $anio_actual = date('Y');
          for ($i = $anio_actual; $i >= $anio_actual - 5; $i--) {
              echo "<option value='$i'>$i</option>";
          }
        ?>
      </select>
    </div>
  </div>

  <div class="row">
    <div class="col-md-3">
      <div class="card bg-danger text-white p-3">
        <h5>Abiertos</h5>
        <h2 id="abiertos_filtro">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-warning text-white p-3">
        <h5>En proceso</h5>
        <h2 id="proceso_filtro">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-success text-white p-3">
        <h5>Cerrados</h5>
        <h2 id="cerrados_filtro">0</h2>
      </div>
    </div>
    <div class="col-md-3">
      <div class="card bg-primary text-white p-3">
        <h5>Total</h5>
        <h2 id="total_filtro">0</h2>
      </div>
    </div>
  </div>
</div>
<br>
<h3><font dir="auto" style="vertical-align: inherit;"><font dir="auto" style="vertical-align: inherit;">Reporte de mantenimientos correctivos</font></font></h3>
<br>
<button type="button" class="btn btn-inline btn-primary"><font dir="auto" style="vertical-align: inherit;"><font dir="auto" style="vertical-align: inherit;"><a href="../reportes/mantenimientos coretivos.php">reporte</a></font></font></button>
	<br><br>
</div><!--.page-content-->
	<?php require_once("../mainjs/js.php");?>
	<script src="js/indicadores.js"></script>
	<script src="js/estilos.js"></script>
</body>
</html>
<?php
}else{
	header("location:".conectar::ruta()."index.php");
}
?>