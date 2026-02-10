<?php
class Usuario extends Conectar {

    public function registrar($documento, $nombres, $apellidos, $correo, $password) {
        $conectar = parent::conexion();

        // Verificar si ya existe el ID o correo
        $sql = "SELECT * FROM tm_usuario WHERE usu_id = ? OR usu_correo = ?";
        $stmt = $conectar->prepare($sql);
        $stmt->execute([$documento, $correo]);
        $resultado = $stmt->fetch();

        if ($resultado) {
            return false; // Usuario ya existe
        }

        // Cifrar contraseña
        $hash = password_hash($password, PASSWORD_DEFAULT);

        // Insertar usuario
        $sql = "INSERT INTO tm_usuario (usu_id, usu_mon, usu_ape, usu_correo, usu_pass, fecha_crea, estado, rol)
                VALUES (?, ?, ?, ?, ?, NOW(), 1, 'usuario')";

        $stmt = $conectar->prepare($sql);

        $stmt->bindValue(1, $documento);
        $stmt->bindValue(2, $nombres);
        $stmt->bindValue(3, $apellidos);
        $stmt->bindValue(4, $correo);
        $stmt->bindValue(5, $hash);

        $stmt->execute();

        return true;
    }
}
?>