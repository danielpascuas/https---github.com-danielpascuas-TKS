<?php 
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

class Conectar { 
    protected $dbh;

    // Conexión a la base de datos
    public function conexion() {
        try {
            $this->dbh = new PDO("mysql:host=localhost;dbname=contrasenas;charset=utf8", "root", "awR-FzYb6ZOmU2vG");
            $this->dbh->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            // Configurar UTF-8 para compatibilidad
            $this->set_names();
            return $this->dbh;
        } catch (Exception $e) {
            die("¡ERROR BD!: " . $e->getMessage());
        }
    }

    // Alias para obtener la conexión
    public function get_conexion() {
        return $this->conexion();
    }

    // Método para establecer codificación UTF-8
    public function set_names() {
        if ($this->dbh) {
            $this->dbh->exec("SET NAMES 'utf8'");
        }
    }

    // Ruta base del proyecto
    public static function ruta() {
        return "http://10.10.1.202/TKS/";
    }
}
?>