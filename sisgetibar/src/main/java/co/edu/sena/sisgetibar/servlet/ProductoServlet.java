package co.edu.sena.sisgetibar.servlet;

import co.edu.sena.sisgetibar.dao.ProductoDAO;
import co.edu.sena.sisgetibar.dao.ProveedorDAO;
import co.edu.sena.sisgetibar.modelo.Producto;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Controlador del módulo de productos.
 *
 * GET  /productos                  -> lista (con ?q=texto filtra por nombre o código)
 * GET  /productos?accion=nuevo     -> formulario vacío
 * GET  /productos?accion=editar&id=N -> formulario con los datos del producto
 * POST /productos (accion=guardar)  -> crea o actualiza
 * POST /productos (accion=eliminar) -> elimina
 */
@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    private final ProductoDAO productoDAO = new ProductoDAO();
    private final ProveedorDAO proveedorDAO = new ProveedorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "listar";
        }
        try {
            switch (accion) {
                case "nuevo":
                    mostrarFormulario(request, response, new Producto(), null);
                    break;
                case "editar":
                    editar(request, response);
                    break;
                default:
                    listar(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Error de base de datos", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        try {
            if ("eliminar".equals(accion)) {
                eliminar(request, response);
            } else {
                guardar(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Error de base de datos", e);
        }
    }

    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        String texto = request.getParameter("q");
        request.setAttribute("productos", productoDAO.listar(texto));
        request.setAttribute("q", texto == null ? "" : texto);
        request.getRequestDispatcher("/listado.jsp").forward(request, response);
    }

    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        Integer id = parseEntero(request.getParameter("id"));
        Producto producto = id == null ? null : productoDAO.obtenerPorId(id);
        if (producto == null) {
            response.sendRedirect(request.getContextPath() + "/productos?error=noexiste");
            return;
        }
        mostrarFormulario(request, response, producto, null);
    }

    private void guardar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        Producto p = new Producto();
        Integer id = parseEntero(request.getParameter("idProducto"));
        p.setIdProducto(id == null ? 0 : id);
        p.setCodigoBarras(texto(request, "codigoBarras"));
        p.setNombreProducto(texto(request, "nombreProducto"));
        p.setPrecioCompra(parseDecimal(request.getParameter("precioCompra")));
        p.setPrecioVenta(parseDecimal(request.getParameter("precioVenta")));
        Integer stockActual = parseEntero(request.getParameter("stockActual"));
        Integer stockMinimo = parseEntero(request.getParameter("stockMinimo"));
        Integer idProveedor = parseEntero(request.getParameter("idProveedor"));
        p.setStockActual(stockActual == null ? -1 : stockActual);
        p.setStockMinimo(stockMinimo == null ? -1 : stockMinimo);
        p.setIdProveedor(idProveedor == null ? 0 : idProveedor);

        List<String> errores = validar(p);
        if (errores.isEmpty()) {
            try {
                boolean esNuevo = p.getIdProducto() == 0;
                if (esNuevo) {
                    productoDAO.crear(p);
                } else {
                    productoDAO.actualizar(p);
                }
                response.sendRedirect(request.getContextPath()
                        + "/productos?ok=" + (esNuevo ? "creado" : "actualizado"));
                return;
            } catch (SQLIntegrityConstraintViolationException e) {
                errores.add("El código de barras ya existe o el proveedor no es válido.");
            }
        }
        mostrarFormulario(request, response, p, errores);
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Integer id = parseEntero(request.getParameter("idProducto"));
        String destino = "/productos?error=noexiste";
        if (id != null) {
            try {
                destino = productoDAO.eliminar(id) > 0
                        ? "/productos?ok=eliminado" : "/productos?error=noexiste";
            } catch (SQLIntegrityConstraintViolationException e) {
                destino = "/productos?error=conventas"; // el producto ya fue vendido
            }
        }
        response.sendRedirect(request.getContextPath() + destino);
    }

    private void mostrarFormulario(HttpServletRequest request, HttpServletResponse response,
            Producto producto, List<String> errores)
            throws SQLException, ServletException, IOException {
        request.setAttribute("producto", producto);
        request.setAttribute("errores", errores);
        request.setAttribute("proveedores", proveedorDAO.listar());
        request.getRequestDispatcher("/formulario.jsp").forward(request, response);
    }

    private List<String> validar(Producto p) {
        List<String> errores = new ArrayList<>();
        if (p.getCodigoBarras().isEmpty() || p.getCodigoBarras().length() > 50) {
            errores.add("El código de barras es obligatorio (máximo 50 caracteres).");
        }
        if (p.getNombreProducto().isEmpty() || p.getNombreProducto().length() > 100) {
            errores.add("El nombre es obligatorio (máximo 100 caracteres).");
        }
        if (p.getPrecioCompra() == null || p.getPrecioCompra().signum() <= 0) {
            errores.add("El precio de compra debe ser un número mayor que cero.");
        }
        if (p.getPrecioVenta() == null || p.getPrecioVenta().signum() <= 0) {
            errores.add("El precio de venta debe ser un número mayor que cero.");
        }
        if (p.getStockActual() < 0) {
            errores.add("El stock actual debe ser un entero mayor o igual a cero.");
        }
        if (p.getStockMinimo() < 0) {
            errores.add("El stock mínimo debe ser un entero mayor o igual a cero.");
        }
        if (p.getIdProveedor() <= 0) {
            errores.add("Seleccione un proveedor.");
        }
        return errores;
    }

    private String texto(HttpServletRequest request, String parametro) {
        String valor = request.getParameter(parametro);
        return valor == null ? "" : valor.trim();
    }

    private Integer parseEntero(String valor) {
        try {
            return valor == null ? null : Integer.valueOf(valor.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private BigDecimal parseDecimal(String valor) {
        try {
            return valor == null ? null : new BigDecimal(valor.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}
