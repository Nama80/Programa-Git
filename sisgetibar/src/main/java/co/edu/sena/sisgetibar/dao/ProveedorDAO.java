package co.edu.sena.sisgetibar.dao;

import co.edu.sena.sisgetibar.modelo.Proveedor;
import co.edu.sena.sisgetibar.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** Acceso a datos de la tabla proveedor (solo lectura para el formulario). */
public class ProveedorDAO {

    private static final String SQL_LISTAR =
            "SELECT id_proveedor, nombre_empresa FROM proveedor ORDER BY nombre_empresa";

    public List<Proveedor> listar() throws SQLException {
        List<Proveedor> proveedores = new ArrayList<>();
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(SQL_LISTAR);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                proveedores.add(new Proveedor(rs.getInt("id_proveedor"),
                        rs.getString("nombre_empresa")));
            }
        }
        return proveedores;
    }
}
