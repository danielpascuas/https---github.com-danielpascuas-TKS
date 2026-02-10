$(document).ready(function(){

    // --- Listar tickets ---
    $.ajax({
        url: "../../controller/consultarticket.php?op=listar",
        type: "GET",
        dataType: "json",
        success: function(data){
            let html = "";
            data.forEach(function(t){
                let estadoClass = "";
                if(t.estado === "Abierto") estadoClass = "estado-abierto";
                if(t.estado === "Cerrado") estadoClass = "estado-cerrado";
                if(t.estado === "En proceso") estadoClass = "estado-proceso";

                html += `
                    <tr>
                        <td>${t.tick_id}</td>
                        <td>${t.servicio}</td>
                        <td>${t.titulo}</td>
                        <td>${t.descripcion}</td>
                        <td>${t.fecha}</td>
                        <td class="${estadoClass}">${t.estado}</td>
                        <td>
                        <a href="https://docs.google.com/forms/d/e/1FAIpQLSdMwtotqLOR-iHYIuNeF4fXOOej7vDYdO8vGQ0mJX4nnubk5A/viewform?usp=header" 
                               target="_blank" 
                               class="btn btn-danger btn-sm">
                               encuesta 
                            </a>
                        </td>
                        <td>
                            <a href="../../view/responderticket/?id=${t.tick_id}" 
                               class="btn btn-primary btn-sm">
                               Responder
                            </a>
                            <a href="../../view/imprimir/index.php?id=${t.tick_id}" 
                               target="_blank" 
                               class="btn btn-danger btn-sm">
                               Imprimir PDF
                            </a>
                        </td>
                    </tr>
                `;
            });
            $("#ticket_data tbody").html(html);
        },
        error: function(xhr, status, error) {
            console.log("Error en AJAX:", error);
            console.log(xhr.responseText);
        }
    });

    
});

