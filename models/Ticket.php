<?php
class Ticket extends Conectar {

    public function listar_ticket_x_usuario($usu_id) {
        $conectar = parent::conexion();
        parent::set_name();
    
        $sql = "SELECT 
                    tick_id,
                    tick_titulo,
                    tick_descrip,
                    fecha_creacion,
                    estado,
                    est,
                    usu_mon,
                    usu_ape
                FROM tm_ticket
                WHERE usu_id = ? AND est = '1'
                ORDER BY tick_id DESC";
        
        $sql = $conectar->prepare($sql);
        $sql->bindValue(1, $usu_id, PDO::PARAM_INT);
        $sql->execute();
    
        return $sql->fetchAll(PDO::FETCH_ASSOC);
    }
}