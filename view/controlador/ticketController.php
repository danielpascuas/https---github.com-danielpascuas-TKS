<?php
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

require_once("../../config/conexion.php");
require_once("../../models/Ticket.php");
require_once("../../config/notificaciones.php"); // <-- nuevo

$ticket = new Ticket();

if (isset($_POST["action"]) && $_POST["action"] == "add") {

    $conectar = new Conectar();
    $dbh = $conectar->get_conexion();
    $conectar->set_names();

    $usu_id  = $_POST['usu_id'];
    $usu_nom = $_POST['usu_mon'];
    $usu_ape = $_POST['usu_ape'];
    $cat_id = $_POST['cat_id'];
    $tick_titulo = $_POST['tick_titulo'];
    $tick_descrip = $_POST['tick_descrip'];

    $sql = "INSERT INTO tm_ticket 
            (usu_id, usu_mon, usu_ape, cat_id, tick_titulo, tick_descrip, estado) 
            VALUES (:usu_id, :usu_mon, :usu_ape, :cat_id, :tick_titulo, :tick_descrip, 1)";
    $stmt = $dbh->prepare($sql);

    $stmt->bindParam(':usu_id', $usu_id);
    $stmt->bindParam(':usu_mon', $usu_nom);
    $stmt->bindParam(':usu_ape', $usu_ape);
    $stmt->bindParam(':cat_id', $cat_id);
    $stmt->bindParam(':tick_titulo', $tick_titulo);
    $stmt->bindParam(':tick_descrip', $tick_descrip);

    if ($stmt->execute()) {
        $ticket_id = $dbh->lastInsertId();

        // 🚀 Enviar notificación a Telegram
        $mensaje = "🆕 Nuevo Ticket creado\n\n".
                   "ID: #$ticket_id\n".
                   "Título: $tick_titulo\n".
                   "Usuario: $usu_nom $usu_ape\n".
                   "Descripción: $tick_descrip";
        enviarTelegram($mensaje);

        header("Location: ../../view/nuevoTicket/index.php?msg=ok&ticket_id=" . $ticket_id);
        exit();
    } else {
        echo "❌ Error al guardar el ticket.";
    }
}
?>