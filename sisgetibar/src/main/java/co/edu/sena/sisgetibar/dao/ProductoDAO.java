package co.edu.sena.sisgetibar.dao;

import co.edu.sena.sisgetibar.modelo.Producto;
import co.edu.sena.sisgetibar.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * CRUD de la tabla producto con JDBC.
 * C = crear, R = listar / buscar / obtenerPorId, U = actualizar, D = eliminar.
 */
public class ProductoDAO {

    private static final String SQL_SELECT_BASE =
            "SELECT p.id_producto, p.codigo_barras, p.nombre_producto, p.precio_compra, "
            + "p.precio_venta, p.stock_actual, p.stock_minimo, p.id_proveedor, "
            + "pr.nombre_empresa "
            + "FROM producto p INNER JOIN proveedor pr ON pr.id_proveedor = p.id_proveedor ";

    private static final String SQL_INSERT =
            "INSERT INTO producto (codigo_barras, nombre_producto, precio_compra, "
            + "precio_venta, stock_actual, stock_minimo, id_proveedor) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?)";

    private static final String SQL_UPDATE =
            "UPDATE producto SET codigo_barras = ?, nombre_producto = ?, precio_compra = ?, "
            + "precio_venta = ?, stock_actual = ?, stock_minimo = ?, id_proveedor = ? "
            + "WHERE id_producto = ?";

    private static final String SQL_DELETE =
            "DELETE FROM producto WHERE id_producto = ?";

    /** CREATE: inserta un producto. */
    public int crear(Producto p) throws SQLException {
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(SQL_INSERT)) {
            ps.setString(1, p.getCodigoBarras());
            ps.setString(2, p.getNombreProducto());
            ps.setBigDecimal(3, p.getPrecioCompra());
            ps.setBigDecimal(4, p.getPrecioVenta());
            ps.setInt(5, p.getStockActual());
            ps.setInt(6, p.getStockMinimo());
            ps.setInt(7, p.getIdProveedor());
            return ps.executeUpdate();
        }
    }

    /** READ: lista todos los productos, o filtra por nombre / código si hay texto. */
    public List<Producto> listar(String texto) throws SQLException {
        boolean filtrar = texto != null && !texto.trim().isEmpty();
        String sql = SQL_SELECT_BASE
                + (filtrar ? "WHERE p.nombre_producto LIKE ? OR p.codigo_barras LIKE ? " : "")
                + "ORDER BY p.nombre_producto";
        List<Producto> productos = new ArrayList<>();
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            if (filtrar) {
                String patron = "%" + texto.trim() + "%";
                ps.setString(1, patron);
                ps.setString(2, patron);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    productos.add(mapear(rs));
                }
            }
        }
        return productos;
    }

    /** READ: busca un producto por su id; devuelve null si no existe. */
    public Producto obtenerPorId(int id) throws SQLException {
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(
                     SQL_SELECT_BASE + "WHERE p.id_producto = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? mapear(rs) : null;
            }
        }
    }

    /** UPDATE: modifica un producto existente. */
    public int actualizar(Producto p) throws SQLException {
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(SQL_UPDATE)) {
            ps.setString(1, p.getCodigoBarras());
            ps.setString(2, p.getNombreProducto());
            ps.setBigDecimal(3, p.getPrecioCompra());
            ps.setBigDecimal(4, p.getPrecioVenta());
            ps.setInt(5, p.getStockActual());
            ps.setInt(6, p.getStockMinimo());
            ps.setInt(7, p.getIdProveedor());
            ps.setInt(8, p.getIdProducto());
            return ps.executeUpdate();
        }
    }

    /** DELETE: elimina un producto por id. */
    public int eliminar(int id) throws SQLException {
        try (Connection cn = Conexion.obtener();
             PreparedStatement ps = cn.prepareStatement(SQL_DELETE)) {
            ps.setInt(1, id);
            return ps.executeUpdate();
        }
    }

    private Producto mapear(ResultSet rs) throws SQLException {
        Producto p = new Producto();
        p.setIdProducto(rs.getInt("id_producto"));
        p.setCodigoBarras(rs.getString("codigo_barras"));
        p.setNombreProducto(rs.getString("nombre_producto"));
        p.setPrecioCompra(rs.getBigDecimal("precio_compra"));
        p.setPrecioVenta(rs.getBigDecimal("precio_venta"));
        p.setStockActual(rs.getInt("stock_actual"));
        p.setStockMinimo(rs.getInt("stock_minimo"));
        p.setIdProveedor(rs.getInt("id_proveedor"));
        p.setNombreProveedor(rs.getString("nombre_empresa"));
        return p;
    }
}
