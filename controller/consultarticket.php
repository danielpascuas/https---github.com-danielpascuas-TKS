<?php 
session_start();
require_once("../config/conexion.php");
require_once("../models/ticketconsul.php");

$ticket = new Ticket();

switch ($_GET["op"]) {

    case "listar":
        $usu_id  = $_SESSION["usu_id"];
        $usu_rol = $_SESSION["usu_rol"];  

        $datos = $ticket->listar_tickets($usu_id, $usu_rol);
        echo json_encode($datos);
        break;

    // 🔹 Nuevo: notificaciones para el admin
    case "notificaciones":
        $conectar = new Conectar();
        $dbh = $conectar->conexion();

        // Buscar tickets creados en los últimos 30 segundos
        $sql = "SELECT 
                    tick_id, 
                    cat_id,
                    tick_titulo, 
                    tick_descrip, 
                    fecha_creacion 
                FROM tm_ticket
                WHERE fecha_creacion >= (NOW() - INTERVAL 5 SECOND)
                ORDER BY tick_id DESC";

        $stmt = $dbh->prepare($sql);
        $stmt->execute();
        $datos = $stmt->fetchAll(PDO::FETCH_ASSOC);

        echo json_encode($datos);
        break;
}
?>