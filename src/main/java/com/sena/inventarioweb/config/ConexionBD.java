package com.sena.inventarioweb.config;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

/**
 * Clase encargada de administrar la conexion con la base de datos.
 * Se usa SQLite por medio de JDBC para facilitar la ejecucion local del proyecto.
 */
public final class ConexionBD {

    private static final String DIRECTORIO_BASE_DATOS = "database";
    private static final String PROP_BASE_DATOS = "inventario.db.path";
    private static final String RUTA_POR_DEFECTO = "database/inventario.db";

    private ConexionBD() {
        // Constructor privado para evitar instancias de clase utilitaria.
    }

    /**
     * Retorna una conexion activa con la base de datos.
     *
     * @return objeto Connection de JDBC.
     * @throws SQLException si ocurre un error de conexion.
     */
    public static Connection obtenerConexion() throws SQLException {
        crearDirectorioBaseDatos();
        registrarDriverSqlite();
        return DriverManager.getConnection(construirUrlConexion());
    }

    /**
     * Crea la tabla principal del modulo si no existe.
     */
    public static void inicializarBaseDatos() {
        String sql = """
                CREATE TABLE IF NOT EXISTS productos (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    nombre TEXT NOT NULL,
                    descripcion TEXT NOT NULL,
                    precio REAL NOT NULL CHECK (precio >= 0),
                    cantidad INTEGER NOT NULL CHECK (cantidad >= 0),
                    activo INTEGER NOT NULL DEFAULT 1,
                    fecha_creacion TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
                );
                """;

        try (Connection conexion = obtenerConexion();
             Statement sentencia = conexion.createStatement()) {
            sentencia.execute(sql);
        } catch (SQLException excepcion) {
            System.err.println("Error al inicializar la base de datos: " + excepcion.getMessage());
        }
    }

    private static void crearDirectorioBaseDatos() {
        Path rutaBase = obtenerRutaBaseDatos();
        try {
            Files.createDirectories(rutaBase.getParent());
        } catch (IOException excepcion) {
            System.err.println("No fue posible crear el directorio de base de datos: " + excepcion.getMessage());
        }
    }

    private static String construirUrlConexion() {
        return "jdbc:sqlite:" + obtenerRutaBaseDatos().toString().replace("\\", "/");
    }

    private static Path obtenerRutaBaseDatos() {
        String rutaConfigurada = System.getProperty(PROP_BASE_DATOS, RUTA_POR_DEFECTO);
        return Path.of(rutaConfigurada);
    }

    private static void registrarDriverSqlite() throws SQLException {
        try {
            Class.forName("org.sqlite.JDBC");
        } catch (ClassNotFoundException excepcion) {
            throw new SQLException("No se encontro el driver JDBC de SQLite.", excepcion);
        }
    }
}