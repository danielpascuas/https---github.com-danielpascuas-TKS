<?php
function backup_db($baseDatos, $botToken, $chatID){

    $host = "localhost";
    $usuario = "root";
    $clave = "awR-FzYb6ZOmU2vG";
    $rutaMysqlDump = "C:\\xampp\\mysql\\bin\\mysqldump.exe";
    $carpetaBackups = __DIR__ . "\\..\\backups";

    if (!file_exists($carpetaBackups)) {
        mkdir($carpetaBackups, 0777, true);
    }

    $fecha = date("Y-m-d_H-i-s");
    $archivoSQL = "{$carpetaBackups}\\{$baseDatos}_{$fecha}.sql";

    $comando = "\"{$rutaMysqlDump}\" -h {$host} -u {$usuario}";
    if ($clave != "") $comando .= " -p{$clave}";
    $comando .= " {$baseDatos} > \"{$archivoSQL}\"";

    system($comando);

    if (!file_exists($archivoSQL) || filesize($archivoSQL) == 0) {
        return "❌ Falló backup: {$baseDatos}";
    }

    // 👉 ENVIAR A TELEGRAM
    $url = "https://api.telegram.org/bot{$botToken}/sendDocument";
    $mensaje = "📦 Backup BD\n💾 {$baseDatos}\n🕒 {$fecha}";

    $post = [
        'chat_id' => $chatID,
        'caption' => $mensaje,
        'document' => new CURLFile($archivoSQL)
    ];

    $ch = curl_init($url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, $post);
    $res = curl_exec($ch);
    curl_close($ch);

    if (strpos($res, '"ok":true') === false) {
        return "⚠️ Backup {$baseDatos} creado pero NO enviado a Telegram";
    }

    return "✅ Backup {$baseDatos} enviado a Telegram";
}
