package co.edu.sena.sisgetibar.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Fábrica de conexiones JDBC hacia la base de datos db_sisgetibar.
 * Lee los parámetros del archivo db.properties (carpeta resources).
 */
public final class Conexion {

    private static final String URL;
    private static final String USUARIO;
    private static final String CLAVE;

    static {
        Properties propiedades = new Properties();
        try (InputStream entrada = Conexion.class.getClassLoader()
                .getResourceAsStream("db.properties")) {
            if (entrada == null) {
                throw new IllegalStateException("No se encontró db.properties");
            }
            propiedades.load(entrada);
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (IOException | ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
        URL = propiedades.getProperty("db.url");
        USUARIO = propiedades.getProperty("db.usuario");
        CLAVE = propiedades.getProperty("db.clave");
    }

    private Conexion() {
    }

    /**
     * Abre una nueva conexión. Quien la solicita debe cerrarla
     * (se recomienda try-with-resources).
     *
     * @return conexión abierta a MySQL
     * @throws SQLException si no se puede conectar
     */
    public static Connection obtener() throws SQLException {
        return DriverManager.getConnection(URL, USUARIO, CLAVE);
    }
}
