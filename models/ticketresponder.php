<?php
class TicketResponder extends Conectar {

    public function responder_ticket($ticket_id, $respuesta, $estado, $usu_id, $usu_mon, $usu_ape) {
        $conectar = parent::conexion();
        parent::set_names();

        // 1. Insertar respuesta en tm_respuesta
        $sql = "INSERT INTO tm_respuesta (tick_id, usu_id, usu_mon, usu_ape, respuesta, fecha_creacion) 
                VALUES (?, ?, ?, ?, ?, NOW())";
        $stmt = $conectar->prepare($sql);
        $stmt->bindValue(1, $ticket_id);
        $stmt->bindValue(2, $usu_id);
        $stmt->bindValue(3, $usu_mon);
        $stmt->bindValue(4, $usu_ape);
        $stmt->bindValue(5, $respuesta);
        $stmt->execute();

        // 2. Actualizar estado en tm_ticket
        $sql2 = "UPDATE tm_ticket 
                 SET estado = ? 
                 WHERE tick_id = ?";
        $stmt2 = $conectar->prepare($sql2);
        $stmt2->bindValue(1, $estado);
        $stmt2->bindValue(2, $ticket_id);
        $stmt2->execute();
    }
}
?>