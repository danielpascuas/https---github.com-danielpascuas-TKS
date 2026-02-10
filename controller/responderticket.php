<?php 
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

require_once("../config/conexion.php");
require_once("../models/TicketResponder.php"); // incluir el modelo

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (
        isset($_POST["tick_id"]) && 
        isset($_POST["respuesta"]) && 
        isset($_POST["estado"]) &&
        isset($_POST["usu_id"]) && 
        isset($_POST["usu_mon"]) && 
        isset($_POST["usu_ape"])
    ) {
        $tick_id   = $_POST["tick_id"];
        $respuesta = $_POST["respuesta"];
        $estado    = $_POST["estado"];
        $usu_id    = $_POST["usu_id"];
        $usu_mon   = $_POST["usu_mon"];
        $usu_ape   = $_POST["usu_ape"];

        try {
            // Instancia del modelo
            $ticketResponder = new TicketResponder();
            $ticketResponder->responder_ticket($tick_id, $respuesta, $estado, $usu_id, $usu_mon, $usu_ape);

            // 🚨 Solo si se cierra el ticket
            if ($estado === "Cerrado") {
                $conectar = new Conectar();
                $cn = $conectar->conexion();

                // 1. Buscar al creador del ticket
                $sql = "SELECT usu_id FROM tm_ticket WHERE tick_id = ?";
                $stmt = $cn->prepare($sql);
                $stmt->execute([$tick_id]);
                $ticket = $stmt->fetch(PDO::FETCH_ASSOC);

                if ($ticket) {
                    $usu_id_destino = $ticket["usu_id"];

                    // 2. Insertar notificación solo para el creador
                    $mensaje = "El ticket #$tick_id fue cerrado por $usu_mon $usu_ape.";
                    $sql = "INSERT INTO notificaciones (ticket_id, mensaje, fecha, leido, usu_id_destino)
                            VALUES (?, ?, NOW(), 0, ?)";
                    $stmt = $cn->prepare($sql);
                    $stmt->execute([$tick_id, $mensaje, $usu_id_destino]);
                }
            }

            echo "ok";
        } catch (Exception $e) {
            echo "error: " . $e->getMessage();
        }
    } else {
        echo "faltan_datos";
    }
} else {
    echo "no_post";
}
?>