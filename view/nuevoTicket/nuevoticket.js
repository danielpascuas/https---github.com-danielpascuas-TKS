$(document).ready(function() {
    $('#ticket_form').on('submit', function(e) {
        var cat = $('#cat_id').val();
        var titulo = $('#tick_titulo').val();
        var descrip = $('#tick_descrip').val();

        if(cat === "" || titulo === "" || descrip.trim() === "") {
            alert("Todos los campos son obligatorios.");
            e.preventDefault();
        }
    });
}); 