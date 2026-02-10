<?php
require "../copias/backup_funcion.php";

$botToken = "7501721898:AAEf6MoMh0hdyow00EYFVmgjdBKuw1X8YTA";
$chatID = "-5076574289";

echo backup_db("contrasenas", $botToken, $chatID) . "<br>";
echo backup_db("inventarios", $botToken, $chatID) . "<br>";
echo backup_db("inventario_pc", $botToken, $chatID) . "<br>";
echo backup_db("checklist_equipos", $botToken, $chatID);