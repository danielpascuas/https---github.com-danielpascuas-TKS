<?php
function enviarTelegram($mensaje) {
    // ⚠️ Sustituye por tu token y chat_id reales
    $token = "7501721898:AAEf6MoMh0hdyow00EYFVmgjdBKuw1X8YTA";
    $chat_id = "-1003039118281"; // puede ser el tuyo o el de un grupo

    $url = "https://api.telegram.org/bot$token/sendMessage";
    $data = [
        'chat_id' => $chat_id,
        'text' => $mensaje,
        'parse_mode' => 'HTML'
    ];

    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, $url);
    curl_setopt($ch, CURLOPT_POST, true);
    curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    $response = curl_exec($ch);
    curl_close($ch);

    return $response;
}