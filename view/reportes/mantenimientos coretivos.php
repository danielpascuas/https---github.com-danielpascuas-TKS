<?php
require_once(__DIR__ . "/../../config/conexion.php");

$obj = new Conectar();
$conectar = $obj->conexion();

$sql = "SELECT 
            YEAR(fecha_creacion) AS anio,
            MONTH(fecha_creacion) AS mes,
            COUNT(*) AS total_tickets
        FROM tm_ticket
        WHERE tick_titulo = 'computador'
        GROUP BY YEAR(fecha_creacion), MONTH(fecha_creacion)
        ORDER BY anio, mes";

$query = $conectar->prepare($sql);
$query->execute();
$datos = $query->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<title>Reporte de Tickets por Mes</title>
<style>
table { 
    width: 50%; 
    border-collapse: collapse; 
}
td, th {
    border: 1px solid #444;
    padding: 8px;
    text-align: center;
}
</style>
</head>
<body>

<h2>Tickets por Mes - Solo "coretivos"</h2>

<table>
    <tr>
        <th>Año</th>
        <th>Mes</th>
        <th>Total Tickets</th>
    </tr>

    <?php foreach($datos as $row): ?>
    <tr>
        <td><?php echo $row['anio']; ?></td>
        <td><?php echo $row['mes']; ?></td>
        <td><?php echo $row['total_tickets']; ?></td>
    </tr>
    <?php endforeach; ?>

</table>
<br>
<br>
<a href="../home/index.php"><button type="submit" class="btn btn-warning">Salir</butto></a>
</body>
</html>