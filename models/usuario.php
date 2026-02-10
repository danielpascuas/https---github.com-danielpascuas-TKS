<?php
class usuario extends conectar {

    // ========================
    //     LOGIN
    // ========================
    public function login() {
        $conectar = parent::conexion();

        if (isset($_POST["enviar"])) {
            $correo = $_POST["usu_correo"];
            $pass   = $_POST["usu_pass"];

            if (empty($correo) && empty($pass)) {
                header("Location: " . conectar::ruta() . "index.php?m=2");
                exit();
            } else {

                // Buscar usuario por correo
                $sql = "SELECT * FROM tm_usuario 
                        WHERE usu_correo = ? 
                        AND estado = 1";
                $stmt = $conectar->prepare($sql);
                $stmt->bindValue(1, $correo);
                $stmt->execute();
                $resultado = $stmt->fetch(PDO::FETCH_ASSOC);

                // Validar si existe y si la contraseña coincide
                if ($resultado && password_verify($pass, $resultado["usu_pass"])) {

                    $_SESSION["usu_id"]  = $resultado["usu_id"];
                    $_SESSION["usu_mon"] = $resultado["usu_mon"];
                    $_SESSION["usu_ape"] = $resultado["usu_ape"];
                    $_SESSION["usu_rol"] = $resultado["rol"];

                    header("Location: " . conectar::ruta() . "view/nuevoTicket/");
                    exit();

                } else {
                    header("Location: " . conectar::ruta() . "index.php?m=1");
                    exit();
                }
            }
        }
    }

    // ============================================================
    //  CAMBIAR CONTRASEÑA — Guarda HASH y actualiza fecha_modi
    // ============================================================
    public function cambiar_password_por_correo($correo, $nueva_pass) {
        $conectar = parent::conexion();

        // Hash seguro
        $hash = password_hash($nueva_pass, PASSWORD_DEFAULT);

        $sql = "UPDATE tm_usuario 
                SET usu_pass = ?, fecha_modi = NOW() 
                WHERE usu_correo = ?";
        $stmt = $conectar->prepare($sql);
        $stmt->bindValue(1, $hash);
        $stmt->bindValue(2, $correo);
        $stmt->execute();

        return $stmt->rowCount();
    }

    // ============================================================
    //   CAMBIAR ESTADO DEL ROL (1 = activo, 0 = inactivo)
    //   Guarda también fecha_modi
    // ============================================================
    public function cambiar_estado_rol($correo, $estado) {
        $conectar = parent::conexion();
    
        $sql = "UPDATE tm_usuario 
                SET estado = ?, fecha_modi = NOW() 
                WHERE usu_correo = ?";
        $stmt = $conectar->prepare($sql);
        $stmt->bindValue(1, $estado, PDO::PARAM_INT);
        $stmt->bindValue(2, $correo);
        $stmt->execute();
    
        return $stmt->rowCount();
    }

}
?>