<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once("../config/conexion.php");

class Indicadores extends Conectar {

    // Indicadores generales (sin filtros)
    public function get_indicadores() {
        $conectar = parent::conexion();
        parent::set_names();

        $sql = "SELECT estado, COUNT(*) AS cantidad 
                FROM tm_ticket 
                GROUP BY estado";
        $stmt = $conectar->prepare($sql);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    // Indicadores filtrados por mes y año
    public function get_indicadores_por_mes_anio($mes, $anio) {
        $conectar = parent::conexion();
        parent::set_names();

        $sql = "SELECT estado, COUNT(*) AS cantidad 
                FROM tm_ticket 
                WHERE MONTH(fecha_creacion) = ? 
                  AND YEAR(fecha_creacion) = ?
                GROUP BY estado";
        $stmt = $conectar->prepare($sql);
        $stmt->bindValue(1, $mes);
        $stmt->bindValue(2, $anio);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}
?>