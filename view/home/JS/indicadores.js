$(document).ready(function() {
  const controlador = '../../controller/indicadores.php';

  // 1️⃣ Indicadores generales
  $.ajax({
    url: controlador,
    type: 'POST',
    data: { action: 'listar_indicadores' },
    dataType: 'json',
    success: function(data) {
      console.log('Datos generales:', data);
      let abiertos = 0, proceso = 0, cerrados = 0;

      data.forEach(item => {
        const estado = item.estado.toLowerCase().trim();
        if (estado === 'abierto') abiertos = parseInt(item.cantidad);
        if (estado === 'en proceso' || estado === 'proceso') proceso = parseInt(item.cantidad);
        if (estado === 'cerrado') cerrados = parseInt(item.cantidad);
      });

      $('#abiertos_general').text(abiertos);
      $('#proceso_general').text(proceso);
      $('#cerrados_general').text(cerrados);
      $('#total_general').text(abiertos + proceso + cerrados);
    },
    error: function(xhr, status, error) {
      console.error('Error general:', error);
      console.log(xhr.responseText);
    }
  });

  // 2️⃣ Filtro por mes y año
  $('#mes, #anio').change(function() {
    let mes = $('#mes').val();
    let anio = $('#anio').val();

    if (mes && anio) {
      $.ajax({
        url: controlador,
        type: 'POST',
        data: { action: 'filtrar_por_mes_anio', mes: mes, anio: anio },
        dataType: 'json',
        success: function(data) {
          console.log('Datos filtrados:', data);
          let abiertos = 0, proceso = 0, cerrados = 0;

          data.forEach(item => {
            const estado = item.estado.toLowerCase().trim();
            if (estado === 'abierto') abiertos = parseInt(item.cantidad);
            if (estado === 'en proceso' || estado === 'proceso') proceso = parseInt(item.cantidad);
            if (estado === 'cerrado') cerrados = parseInt(item.cantidad);
          });

          $('#abiertos_filtro').text(abiertos);
          $('#proceso_filtro').text(proceso);
          $('#cerrados_filtro').text(cerrados);
          $('#total_filtro').text(abiertos + proceso + cerrados);
        },
        error: function(xhr, status, error) {
          console.error('Error filtro:', error);
          console.log(xhr.responseText);
        }
      });
    } else {
      $('#abiertos_filtro, #proceso_filtro, #cerrados_filtro, #total_filtro').text(0);
    }
  });
});
