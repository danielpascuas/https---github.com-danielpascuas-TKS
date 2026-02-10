$(document).ready(function() {
    $("#respuesta_form").on("submit", function(e) {
        e.preventDefault();

        $.ajax({
            url: "../../controller/responderticket.php",
            type: "POST",
            data: $(this).serialize(),
            success: function(resp) {
                if (resp.trim() === "ok") {
                    alert("✅ Respuesta guardada con éxito");
                    window.location.href = "../consultarticket/"; 
                } else {
                    alert("❌ Error: " + resp);
                }
            },
            error: function() {
                alert("❌ Error de conexión con el servidor.");
            }
        });
    });
});