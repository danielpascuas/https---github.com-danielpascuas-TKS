<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once(__DIR__ . "/../models/Indicadores.php");
$indicador = new Indicadores();

if (isset($_POST["action"])) {

    // Indicadores generales
    if ($_POST["action"] == "listar_indicadores") {
        $data = $indicador->get_indicadores();
        echo json_encode($data);
        exit();
    }

    // Indicadores filtrados por mes y año
    if ($_POST["action"] == "filtrar_por_mes_anio") {
        $mes = $_POST["mes"];
        $anio = $_POST["anio"];
        $data = $indicador->get_indicadores_por_mes_anio($mes, $anio);
        echo json_encode($data);
        exit();
    }
}
?>