<?php
require_once("../../config/conexion.php");
require_once("../../libs/fpdf/fpdf.php");

class PDF extends FPDF {
    // Encabezado
    function Header() {
        // Logo (ajusta ruta y tamaño)
        $this->Image('../../public/img/logo-2.png',10,6,30);
        $this->Image('../../public/img/LOGO HDG.jpg',160,4,30);

        // Fuente Arial bold 15
        $this->SetFont('Arial','B',15);
        // Título
        $this->Cell(0,10,utf8_decode('Sistema de Tickets'),0,1,'C');
        // Fecha actual
        $this->SetFont('Arial','',10);
        $this->Cell(0,10,'Fecha de impre: '.date('d/m/Y H:i'),0,1,'R');
        $this->Ln(5);
    }

    // Pie de página
    function Footer() {
        // Posición: 1.5 cm del final
        $this->SetY(-15);
        // Arial italic 8
        $this->SetFont('Arial','I',8);
        // Número de página
        $this->Cell(0,10,utf8_decode('Página ').$this->PageNo().'/{nb}',0,0,'C');
    }
}

if (isset($_GET["id"])) {
    $tick_id = intval($_GET["id"]);
    $conectar = new Conectar();
    $dbh = $conectar->conexion();

    // Traer datos del ticket
    $sql = "SELECT tick_id, usu_id, usu_mon, usu_ape, tick_titulo, tick_descrip, fecha_creacion AS fecha_ticket
            FROM tm_ticket WHERE tick_id = ?";
    $stmt = $dbh->prepare($sql);
    $stmt->execute([$tick_id]);
    $ticket = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$ticket) {
        die("❌ No se encontró el ticket con ID $tick_id");
    }

    // Traer respuestas
    $sql2 = "SELECT usu_id, usu_mon, usu_ape, respuesta, fecha_creacion AS fecha_respuesta
             FROM tm_respuesta WHERE tick_id = ? ORDER BY fecha_creacion ASC";
    $stmt2 = $dbh->prepare($sql2);
    $stmt2->execute([$tick_id]);
    $respuestas = $stmt2->fetchAll(PDO::FETCH_ASSOC);

    // Crear PDF
    $pdf = new PDF();
    $pdf->AliasNbPages(); // para numeración total de páginas
    $pdf->AddPage();
    $pdf->SetFont('Arial','B',16);

    // Encabezado del ticket
    $pdf->Cell(0,10,utf8_decode('Ticket #'.$ticket["tick_id"]),0,1,'C');
    $pdf->Ln(5);

    // Datos del ticket
    $pdf->SetFont('Arial','B',12);
    $pdf->Cell(40,10,utf8_decode('Fecha Ticket: '));
    $pdf->SetFont('Arial','',12);
    $pdf->Cell(0,10,utf8_decode($ticket["fecha_ticket"]),0,1);

    $pdf->SetFont('Arial','B',12);
    $pdf->Cell(40,10,utf8_decode('Cc: '));
    $pdf->SetFont('Arial','',12);
    $pdf->Cell(0,10,utf8_decode($ticket["usu_id"]),0,1);

    $pdf->SetFont('Arial','B',12);
    $pdf->Cell(40,10,utf8_decode('Nombre: '));
    $pdf->SetFont('Arial','',12);
    $pdf->Cell(0,10,utf8_decode($ticket["usu_mon"]." ".$ticket["usu_ape"]),0,1);

    $pdf->SetFont('Arial','B',12);
    $pdf->Cell(40,10,utf8_decode('Tipo de equipo: '));
    $pdf->SetFont('Arial','',12);
    $pdf->Cell(0,10,utf8_decode($ticket["tick_titulo"]),0,1);

    $pdf->Ln(5);
    $pdf->SetFont('Arial','B',12);
    $pdf->Cell(0,10,utf8_decode('Problema:'),0,1);
    $pdf->SetFont('Arial','',12);
    $pdf->MultiCell(0,10,utf8_decode($ticket["tick_descrip"]));

    // Firmar después del problema
    $firmaPath = "../../public/firmas/" . $ticket["usu_id"] . ".png";  // Ruta de la firma basada en el usuario
    if (file_exists($firmaPath)) {
        $pdf->Image($firmaPath, 10, $pdf->GetY(), 40); // Firma en la parte inferior
        $pdf->Ln(20); // Espacio para la firma
    }

    // Respuestas
    $pdf->Ln(5);
    $pdf->SetFont('Arial','B',14);
    $pdf->Cell(0,10,utf8_decode('Respuestas'),0,1);

    foreach ($respuestas as $resp) {
        // Usuario ID
        $pdf->SetFont('Arial','B',12);
        $pdf->Cell(40,10,utf8_decode('Cc: '));
        $pdf->SetFont('Arial','',12);
        $pdf->Cell(0,10,utf8_decode($resp["usu_id"]),0,1);
    
        // Nombre completo
        $pdf->SetFont('Arial','B',12);
        $pdf->Cell(40,10,utf8_decode('Nombre: '));
        $pdf->SetFont('Arial','',12);
        $pdf->Cell(0,10,utf8_decode($resp["usu_mon"]." ".$resp["usu_ape"]),0,1);
    
        // Respuesta
        $pdf->SetFont('Arial','B',12);
        $pdf->Cell(40,10,utf8_decode('Respuesta: '),0,1);
        $pdf->SetFont('Arial','',12);
        $pdf->MultiCell(0,10,utf8_decode($resp["respuesta"]));
    
        // Fecha de respuesta
        $pdf->SetFont('Arial','B',12);
        $pdf->Cell(40,10,utf8_decode('Fecha respuesta: '));
        $pdf->SetFont('Arial','',12);
        $pdf->Cell(0,10,utf8_decode($resp["fecha_respuesta"]),0,1);

        // Firmar después de cada respuesta
        $firmaPath = "../../public/firmas/" . $resp["usu_id"] . ".png";  // Ruta de la firma basada en el usuario
        if (file_exists($firmaPath)) {
            $pdf->Image($firmaPath, 10, $pdf->GetY(), 40); // Firma en la parte inferior
            $pdf->Ln(20); // Espacio para la firma
        }
    
        $pdf->Ln(5); // Espacio entre respuestas
    }
    
    // Exportar PDF
    $pdf->Output();
}
?>
