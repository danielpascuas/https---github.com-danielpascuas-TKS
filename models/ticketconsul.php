<?php
class Ticket extends Conectar {

    public function listar_tickets($usu_id, $usu_rol){
        $conectar = parent::conexion();

        if ($usu_rol == "admin") {
            // ✅ Admin ve todos
            $sql = "SELECT 
                        tick_id,
                        cat_id AS servicio,
                        tick_titulo AS titulo,
                        tick_descrip AS descripcion,
                        fecha_creacion AS fecha,
                        estado
                    FROM tm_ticket
                    ORDER BY tick_id DESC";
            $sql = $conectar->prepare($sql);
        } else {
            // ✅ Usuario normal solo sus tickets
            $sql = "SELECT 
                        tick_id,
                        cat_id AS servicio,
                        tick_titulo AS titulo,
                        tick_descrip AS descripcion,
                        fecha_creacion AS fecha,
                        estado
                    FROM tm_ticket
                    WHERE usu_id = :usu_id
                    ORDER BY tick_id DESC";
            $sql = $conectar->prepare($sql);
            $sql->bindValue(":usu_id", $usu_id);
        }

        $sql->execute();
        return $sql->fetchAll(PDO::FETCH_ASSOC);
    }
}
?>